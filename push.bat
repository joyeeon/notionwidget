@echo off
chcp 65001 >nul
cd /d "%~dp0"
where git >nul 2>nul || (echo Git이 설치되어 있지 않아요. https://git-scm.com 에서 설치해 주세요. & pause & exit /b 1)

if not exist ".git" (
  git init -b main
  git remote add origin https://github.com/joyeeon/notionwidget.git
)
git add -A
git commit -m "Add pastel Notion widgets (clock, player)"
git push -u origin main
echo.
echo 완료! 창을 닫아도 돼요.
pause
