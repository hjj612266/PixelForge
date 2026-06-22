@echo off
chcp 65001 >nul
title PixelForge Pack

cd /d "%~dp0"

set "VER=0.1.0"
set "PKG_DIR=%TEMP%\pixelforge-pkg"
set "ZIP_FILE=..\..\Release\PixelForge-v%VER%.zip"

rmdir /s /q "%PKG_DIR%" 2>nul
mkdir "%PKG_DIR%"

copy "index.html" "%PKG_DIR%\" >nul
copy "favicon.svg" "%PKG_DIR%\" >nul
copy "VERSION" "%PKG_DIR%\" >nul
copy "LICENSE" "%PKG_DIR%\" >nul
copy "README.md" "%PKG_DIR%\" >nul

if exist "%ZIP_FILE%" del "%ZIP_FILE%"

powershell -NoProfile -Command "Add-Type -AssemblyName System.IO.Compression.FileSystem; [System.IO.Compression.ZipFile]::CreateFromDirectory('%PKG_DIR%', '%ZIP_FILE%')"

rmdir /s /q "%PKG_DIR%" 2>nul

echo.
echo Package created: %ZIP_FILE%
echo.
pause
