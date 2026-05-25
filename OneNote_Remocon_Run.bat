@echo off
setlocal

set "APP_DIR=%~dp0"
set "ENTRY=%APP_DIR%main.py"

if not exist "%ENTRY%" (
    echo [ERROR] main.py was not found.
    echo Path: "%ENTRY%"
    pause
    exit /b 1
)

where pyw.exe >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    start "" /D "%APP_DIR%" pyw.exe -3 "%ENTRY%"
    exit /b 0
)

where pythonw.exe >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    start "" /D "%APP_DIR%" pythonw.exe "%ENTRY%"
    exit /b 0
)

where py.exe >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    start "" /D "%APP_DIR%" py.exe -3 "%ENTRY%"
    exit /b 0
)

echo [ERROR] Python launcher was not found.
pause
exit /b 1
