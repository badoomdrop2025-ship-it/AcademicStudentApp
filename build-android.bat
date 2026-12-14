@echo off
setlocal
cd /d "%~dp0"
echo ================================================
echo  Student Academic App - Android build preparation
echo ================================================
where node >nul 2>nul || (echo Node.js LTS is not installed. & pause & exit /b 1)
where npm >nul 2>nul || (echo npm is not available. & pause & exit /b 1)
if not exist node_modules (
  echo Installing project dependencies...
  call npm install || (echo Dependency installation failed. & pause & exit /b 1)
)
if not exist android (
  echo Creating the Android project...
  call npx cap add android || (echo Android project creation failed. Check Android/Capacitor requirements. & pause & exit /b 1)
)
echo Syncing app files into Android project...
call npx cap sync android || (echo Android sync failed. & pause & exit /b 1)
echo Opening Android Studio...
call npx cap open android
if errorlevel 1 (
  echo Could not open Android Studio automatically. Open the android folder manually.
  pause
  exit /b 1
)
echo.
echo In Android Studio choose Build ^> Build Bundle(s) / APK(s) ^> Build APK(s).
echo The debug APK will be created under android\app\build\outputs\apk\debug\
pause
