@echo off
title OneHive - App Starter
echo ==========================================
echo   OneHive Fullstack Starter
echo ==========================================

:: Check if Node.js is installed
node -v >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Node.js is not installed! 
    echo Please install it from https://nodejs.org/
    pause
    exit
)

echo [STEP 1] Starting Backend Server...
echo (In a new window)
start "OneHive Backend" cmd /k "cd server && npm install && npm start"

echo [STEP 2] Starting Frontend Client...
echo (In a new window)
start "OneHive Frontend" cmd /k "cd client && npx live-server"

echo ==========================================
echo   All processes are running.
echo   Happy coding!
echo ==========================================
pause
