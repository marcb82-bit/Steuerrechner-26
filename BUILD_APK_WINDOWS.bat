@echo off
echo ============================================================
echo   Dauerhafte Android-APK bauen (Apache Cordova - Open Source)
echo ============================================================
echo.
where cordova >nul 2>nul
if %errorlevel% neq 0 (
    echo Installiere Apache Cordova...
    call npm install -g cordova
)
if not exist "cordova_build" (
    call cordova create cordova_build de.familie.steuerrechner2026 "Steuerrechner 2026"
    cd cordova_build
    call cordova platform add android
    cd ..
)
xcopy /E /Y /I www\* cordova_build\www\
cd cordova_build
call cordova build android
echo.
echo ============================================================
echo FERTIG! Deine dauerhafte APK liegt unter:
echo cordova_build\platforms\android\app\build\outputs\apk\debug\app-debug.apk
echo ============================================================
pause
