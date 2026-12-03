@echo off
title Bulk Barcode Generator 02 - GitHub Push
color 0A

echo ==============================
echo   Bulk Barcode Generator 02
echo   GitHub Auto Upload
echo ==============================
echo.

:: Check Git
git --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Git install nai.
    pause
    exit /b
)

:: Remove old git history
if exist ".git" (
    echo Removing old git history...
    rmdir /s /q .git
)

:: New git init
echo Creating new repository...
git init

:: Main branch
git branch -M main

:: Git identity
git config user.name "oishikkhan34-crypto"
git config user.email "oishikkhan34@gmail.com"

:: Add all files
echo Adding files...
git add .

:: Commit
git commit -m "Initial upload Bulk Barcode Generator 02"

:: Add new GitHub repository
git remote add origin https://github.com/oishikkhan34-crypto/Bulk-Barcode-Generator-02.git

:: Push
echo Uploading to GitHub...
git push -u origin main

echo.
echo ==============================
echo Upload Complete
echo ==============================
pause