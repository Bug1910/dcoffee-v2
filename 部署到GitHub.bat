@echo off
chcp 65001 >nul
echo ================================
echo   DCOFFEE 一鍵部署到 GitHub
echo ================================
echo.

cd /d "%~dp0"

echo 正在上傳更新...
git add .

set /p msg="請輸入更新說明（直接按 Enter 跳過）: "
if "%msg%"=="" set msg=更新網站內容

git commit -m "%msg%"
git push

echo.
echo ================================
echo   完成！約 1 分鐘後網站更新
echo   https://bug1910.github.io/dcoffee-v2/
echo ================================
echo.
pause
