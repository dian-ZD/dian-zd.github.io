@echo off
title HIGHLIGHT Studio - Local Preview
cd /d "%~dp0"

echo.
echo   HIGHLIGHT Studio - Local Preview
echo   --------------------------------
echo   URL: http://localhost:8080
echo   Close this window to stop the server.
echo.

rem Wait ~2s for the server to start, then open the default browser
start "" /b cmd /c "ping -n 3 127.0.0.1 >nul & start http://localhost:8080/index.html"

rem Serve the site (this window stays open while the server runs)
npx --yes serve -l 8080 .