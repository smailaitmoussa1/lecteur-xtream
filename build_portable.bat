@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"

rem --- Recherche de VLC (sert uniquement a copier ses fichiers dans le programme)
set "VLC_DIR=%ProgramFiles%\VideoLAN\VLC"
if not exist "%VLC_DIR%\libvlc.dll" set "VLC_DIR=%ProgramFiles(x86)%\VideoLAN\VLC"
if not exist "%VLC_DIR%\libvlc.dll" goto :novlc

echo === Installation des dependances ===
py -m pip install --upgrade pip
py -m pip install -r requirements.txt pyinstaller
if errorlevel 1 goto :error

echo.
echo === Creation du programme ===
py -m PyInstaller --noconfirm --clean --onedir --windowed --name LecteurXtream app.py
if errorlevel 1 goto :error

echo.
echo === Copie de VLC dans le programme ===
if exist "dist\LecteurXtream\vlc" rmdir /s /q "dist\LecteurXtream\vlc"
mkdir "dist\LecteurXtream\vlc"
copy /y "%VLC_DIR%\libvlc.dll" "dist\LecteurXtream\vlc\" >nul
copy /y "%VLC_DIR%\libvlccore.dll" "dist\LecteurXtream\vlc\" >nul
xcopy "%VLC_DIR%\plugins" "dist\LecteurXtream\vlc\plugins\" /E /I /Q /Y >nul
if errorlevel 1 goto :error

echo.
echo Termine. Dossier a distribuer : dist\LecteurXtream
echo Lance : dist\LecteurXtream\LecteurXtream.exe  (VLC n'a pas besoin d'etre installe)
pause
exit /b 0

:novlc
echo.
echo VLC est introuvable. Installe VLC sur CET ordinateur (meme version 64 bits que Python)
echo puis relance ce script : ses fichiers seront copies dans le programme.
pause
exit /b 1

:error
echo.
echo Echec de la creation du programme.
pause
exit /b 1
