@echo off
setlocal EnableDelayedExpansion
title Quick Shutdown Timer

:menu
cls
echo ==========================================
echo          QUICK SHUTDOWN TIMER
echo ==========================================
echo.
echo   [1] Shutdown after X minutes
echo   [2] Restart after X minutes
echo   [3] Sleep after X minutes
echo   [4] Cancel a scheduled shutdown or restart
echo   [0] Exit
echo.
set "opt="
set /p "opt=Choose an option: "
if "!opt!"=="0" exit /b
if "!opt!"=="4" goto :cancel
if "!opt!"=="1" set "mode=s" & set "label=Shutdown" & goto :ask
if "!opt!"=="2" set "mode=r" & set "label=Restart" & goto :ask
if "!opt!"=="3" set "mode=sleep" & set "label=Sleep" & goto :ask
echo Invalid option.
timeout /t 2 >nul
goto :menu

:ask
echo.
set "mins="
set /p "mins=In how many minutes? (1-600): "
echo !mins!| findstr /r "^[0-9][0-9]*$" >nul
if errorlevel 1 goto :badnum
for /f "tokens=* delims=0" %%a in ("!mins!") do set "mins=%%a"
if not defined mins goto :badnum
if !mins! LSS 1 goto :badnum
if !mins! GTR 600 goto :badnum
set /a secs=mins*60
if "!mode!"=="sleep" goto :dosleep

shutdown /!mode! /t !secs! /c "Scheduled by Quick Shutdown Timer"
if errorlevel 1 goto :fail
echo.
echo !label! scheduled in !mins! minute(s).
echo To cancel it, run this tool again and choose option 4.
echo.
pause
exit /b

:dosleep
echo.
echo The PC will go to sleep in !mins! minute(s).
echo Keep this window open. Press Ctrl+C to cancel.
echo.
timeout /t !secs! /nobreak
powershell -NoProfile -Command "Add-Type -AssemblyName System.Windows.Forms; [System.Windows.Forms.Application]::SetSuspendState('Suspend',$false,$false)"
exit /b

:badnum
echo.
echo Please enter a whole number between 1 and 600.
pause
goto :menu

:fail
echo.
echo Could not schedule it. A shutdown may already be scheduled.
echo Choose option 4 to cancel it, then try again.
pause
goto :menu

:cancel
shutdown /a >nul 2>&1
if errorlevel 1 (
    echo No shutdown or restart was scheduled.
) else (
    echo Scheduled shutdown or restart cancelled.
)
echo.
pause
goto :menu
