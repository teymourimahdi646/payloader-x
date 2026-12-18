@echo off
setlocal
cd /d "%~dp0"
if not exist "src\payload_inbox" mkdir "src\payload_inbox"
if not exist "src\data" mkdir "src\data"
py -3 -m PyInstaller --noconfirm --clean --distpath "dist" --workpath "build" "packaging\PAYLOADER-X.spec" || (echo Build failed & pause & exit /b 1)
set "ISCC=%ProgramFiles(x86)%\Inno Setup 6\ISCC.exe"
if not exist "%ISCC%" set "ISCC=%ProgramFiles%\Inno Setup 6\ISCC.exe"
if not exist "%ISCC%" (echo Inno Setup 6 missing & pause & exit /b 1)
"%ISCC%" "packaging\installer.iss" || (echo Installer failed & pause & exit /b 1)
echo Done. See output folder.
pause
