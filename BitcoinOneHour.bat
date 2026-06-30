@cd /d %~dp0
@echo off
setlocal

echo.
echo ============================================================
echo   Bitcoin One Hour
echo   Crypto mining manager
echo ============================================================
echo.

if not exist "%~dp0RainbowMiner.ps1" (
    echo ERROR: RainbowMiner.ps1 was not found in:
    echo   %~dp0
    echo.
    echo The mining engine is missing. Please reinstall the project.
    pause
    exit /b 1
)

if not exist "%~dp0Start.bat" (
    echo ERROR: Start.bat was not found in:
    echo   %~dp0
    echo.
    echo The original RainbowMiner launcher is missing.
    pause
    exit /b 1
)

call "%~dp0Start.bat"
exit /b %errorlevel%
