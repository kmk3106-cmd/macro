@echo off
cd /d "%~dp0"

echo ============================================
echo   First-time Setup - Connect GitHub Repo
echo ============================================
echo.
echo Run this only ONCE.
echo.

git --version ^>nul 2^>^&1
if errorlevel 1 (
    echo [ERROR] Git is not installed.
    echo.
    echo   Install Git first: https://git-scm.com/download/win
    echo   Then run this file again.
    echo.
    pause
    exit /b 1
)
echo [OK] Git installed
echo.

if exist ".git" (
    echo [INFO] Already set up. Just use deploy.bat from now on.
    echo.
    pause
    exit /b 0
)

echo [1/3] init repo...
git init
git branch -M main

echo.
echo [2/3] connect GitHub url...
git remote add origin https://github.com/kmk3106-cmd/macro.git

echo.
echo [3/3] pull existing GitHub content...
git fetch origin
git pull origin main --allow-unrelated-histories

echo.
echo ============================================
echo   Setup complete!
echo   From now on, just double-click deploy.bat
echo ============================================
echo.
pause
