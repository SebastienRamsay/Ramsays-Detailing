@echo off
title Backend
cd C:\Users\cameron\Documents\Websites\Ramsays-Detailing

:: Run git pull and capture the output in a variable
for /f "delims=" %%a in ('git pull') do set GIT_OUTPUT=%%a
cd C:\Users\cameron\Documents\Websites\Ramsays-Detailing\frontend
:: Check if "Already up to date." is in the output
echo %GIT_OUTPUT% | findstr /C:"Already up to date." >nul
if errorlevel 1 (
    echo "There were changes pulled from the repository. Running npm install and npm run build..."
    
    call npm install
    call npm audit fix
    call npm run build
) else (
    echo "No changes pulled. Skipping npm install and npm run build."
)

:: Start the backend server in the background
cd C:\Users\cameron\Documents\Websites\Ramsays-Detailing\frontend
npm start