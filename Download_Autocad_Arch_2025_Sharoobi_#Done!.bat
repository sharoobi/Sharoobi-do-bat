@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion

title SHAROOBI - SMART DOWNLOADER v2.0
color 0B

REM ====== التوقيع ======
cls
echo ╔═══════════════════════════════════════════════════════════════════════════════════════════════╗
echo ║                                                                                               ║
echo ║   ███████╗██╗  ██╗ █████╗ ██████╗  ██████╗  ██████╗ ██████╗ ██╗                                ║
echo ║   ██╔════╝██║  ██║██╔══██╗██╔══██╗██╔═══██╗██╔═══██╗██╔══██╗██║                                ║
echo ║   ███████╗███████║███████║██████╔╝██║   ██║██║   ██║██████╔╝██║                                ║
echo ║   ╚════██║██╔══██║██╔══██║██╔══██╗██║   ██║██║   ██║██╔══██╗██║                                ║
echo ║   ███████║██║  ██║██║  ██║██║  ██║╚██████╔╝╚██████╔╝██████╔╝██║                                ║
echo ║   ╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝  ╚═════╝ ╚═════╝ ╚═╝                                ║
echo ║                                                                                               ║
echo ║                 SHAROOBI - SMART DOWNLOADER v2.0 ⚡                                           ║
echo ║                                                                                               ║
echo ╚═══════════════════════════════════════════════════════════════════════════════════════════════╝
echo.

REM ====== الرابط ======
set "URL=https://srv948.datagb.top/dll/detail/Nl8sWwE_VA4fUBU2ZDkIeBA1Rh8pRx89WQYwBVZ6BUQTAX8XHWNVGCdSADtSWSlUD2tWBys/AutodeskAutoCADArchitecture2025.x64.z.rar?token=EcKjXCkxOi5ROHJUNHdZNnVFM2k"

REM ====== اسم الملف ======
set "FILENAME=AutodeskAutoCADArchitecture2025.x64.z.rar"
set "DIR=%~dp0downloads"

if not exist "%DIR%" mkdir "%DIR%"

echo [INFO] Download Folder: %DIR%
echo [INFO] File: %FILENAME%
echo.

REM ====== البحث عن aria2 ======
set "ARIA=aria2c.exe"
where aria2c >nul 2>&1

if %ERRORLEVEL% NEQ 0 (
    echo [INFO] aria2 not found, downloading...

    powershell -NoProfile -ExecutionPolicy Bypass -Command ^
    "Invoke-WebRequest 'https://github.com/aria2/aria2/releases/download/release-1.37.0/aria2-1.37.0-win-64bit-build1.zip' -OutFile 'aria2.zip'"

    powershell -NoProfile -ExecutionPolicy Bypass -Command ^
    "Expand-Archive aria2.zip -Force"

    for /R %%f in (aria2c.exe) do set "ARIA=%%f"
)

echo.
echo [1] Starting ultra-fast download (aria2)...

REM ====== إعدادات قوية واقعية ======
"%ARIA%" ^
-c ^
-x 16 ^
-s 16 ^
-k 8M ^
--continue=true ^
--auto-file-renaming=false ^
--file-allocation=prealloc ^
--dir="%DIR%" ^
-o "%FILENAME%" ^
"%URL%"

if %ERRORLEVEL% EQU 0 goto DONE

echo.
echo [2] aria2 failed → switching to curl (backup mode)...

curl -L --retry 10 --retry-delay 3 --fail "%URL%" -o "%DIR%\%FILENAME%"

if %ERRORLEVEL% EQU 0 goto DONE

echo.
echo [3] All failed → opening in browser...
start "" "%URL%"
goto END

:DONE
echo.
echo ═══════════════════════════════════════
echo   ✅ DOWNLOAD COMPLETED SUCCESSFULLY
echo   📁 Saved To: %DIR%\%FILENAME%
echo ═══════════════════════════════════════

:END
pause
endlocal