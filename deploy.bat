@echo off
cd /d "%~dp0"

echo ============================================
echo   Purple Macro Builder - GitHub Auto Deploy
echo ============================================
echo.

if exist "index_1.html" (
    copy /Y "index_1.html" "index.html" 1^>nul
    echo [1/4] index_1.html copied to index.html
) else (
    echo [1/4] using index.html
)

echo [2/4] staging changes...
git add -A

git commit -m "update"

echo [3/4] pushing to GitHub...
git push -u origin main
if errorlevel 1 (
    echo.
    echo [ERROR] push failed. check:
    echo   - internet connection
    echo   - GitHub login
    echo   - run setup.bat first if this is the first time
    echo.
    pause
    exit /b 1
)

echo [4/4] deploy done!
echo.
echo   check in 1-2 min:
echo   https://kmk3106-cmd.github.io/macro/
echo.
pause
