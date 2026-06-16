@echo off
title NEXIS Power OS

echo.
echo  NEXIS Power OS Core v2.0
echo  http://localhost:4000
echo.

where node >nul 2>nul
if %errorlevel% neq 0 (
    echo  ERROR: Node.js not found.
    echo  Install from: https://nodejs.org
    pause
    exit /b 1
)

set ROOT=%~dp0

echo  [1/3] Server packages...
cd /d "%ROOT%server"
call npm install
if %errorlevel% neq 0 (
    echo  ERROR: Server npm install failed.
    pause
    exit /b 1
)

echo  [2/3] Building frontend (first run: 1-2 min)...
cd /d "%ROOT%client"
call npm install
if %errorlevel% neq 0 (
    echo  ERROR: Client npm install failed.
    pause
    exit /b 1
)
call npm run build
if %errorlevel% neq 0 (
    echo  ERROR: Build failed.
    pause
    exit /b 1
)

echo  [3/3] Starting server...
echo.
echo  Open: http://localhost:4000
echo  Stop: Ctrl+C
echo.
cd /d "%ROOT%server"
node src/index.js

echo.
echo  Server stopped.
pause
