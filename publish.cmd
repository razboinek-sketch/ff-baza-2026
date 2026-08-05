@echo off
rem Публикация баз фулфилмента на GitHub Pages (запустить двойным кликом)
cd /d "%~dp0"
git init
git config user.name "razboinek-sketch"
git config user.email "razboinek@gmail.com"
git add -A
git commit -m "ff baza publish"
gh repo create ff-baza-2026 --public --source . --push
gh api repos/razboinek-sketch/ff-baza-2026/pages --method POST -f "source[branch]=main" -f "source[path]=/"
echo.
echo ============================================================
echo Gotovo! Stranicy budut dostupny cherez 1-3 minuty:
echo   https://razboinek-sketch.github.io/ff-baza-2026/russia.html
echo   https://razboinek-sketch.github.io/ff-baza-2026/bishkek.html
echo ============================================================
pause
