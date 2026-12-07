@echo off
cd /d "%~dp0"
if not exist ".git" (
  echo Ce dossier n'est pas encore un depot Git.
  echo Lancez d'abord : git clone https://github.com/HerveGuerry/Calendrier-avant.git
  echo ou : git init ^&^& git remote add origin https://github.com/HerveGuerry/Calendrier-avant.git
  pause
  exit /b 1
)
git add -A
git commit -m "Mise a jour calendriers %date% %time%"
git pull --rebase origin main
git push origin main
pause
