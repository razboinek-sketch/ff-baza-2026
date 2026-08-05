@echo off
rem Обновление уже опубликованных баз (запускать после того, как Claude пересобрал russia.html/bishkek.html)
cd /d "%~dp0"
git add -A
git commit -m "update baza"
git push
echo.
echo Gotovo! Stranicy obnovyatsya cherez 1-2 minuty.
pause
