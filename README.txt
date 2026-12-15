Lecteur Xtream - projet Android (Kotlin + Jetpack Compose + Media3/ExoPlayer)

OUVRIR / COMPILER
1. Installer Android Studio (Koala ou plus recent).
2. File > Open > choisir ce dossier, attendre la synchronisation Gradle.
3. Brancher un telephone (debogage USB) puis Run, ou Build > Build APK(s).
   L'APK se trouve dans app/build/outputs/apk/debug/app-debug.apk

SANS ANDROID STUDIO
Mettre ce dossier dans un depot GitHub : l'onglet Actions construit l'APK
(workflow .github/workflows/android.yml) et le propose en telechargement.

FONCTIONS
- Plusieurs listes (serveurs) sauvegardees, choix de la liste au demarrage
- Chaines / Films / Series en un appui, avec categorie, recherche et position memorisees
- Precedent / Suivant, +-10 s, lecture/pause, arret, son coupe, barre de progression
- Plein ecran (paysage), episode suivant automatique

LIMITES
- Les mots de passe sont stockes en clair dans le stockage prive de l'application.
- Les certificats HTTPS invalides ne sont pas acceptes (HTTP simple autorise).
- Code non compile ni teste par son auteur : signaler toute erreur de compilation.
