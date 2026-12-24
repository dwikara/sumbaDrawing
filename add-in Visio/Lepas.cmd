@echo off
rem Melepas add-in sumbaDrawing. Gambar yang sudah dibuat tidak terpengaruh.
tasklist /fi "imagename eq VISIO.EXE" | find /i "VISIO.EXE" >nul && (echo Tutup Visio dulu, lalu jalankan lagi. & pause & exit /b 1)
reg delete "HKCU\Software\Microsoft\Visio\Addins\PlnSurvey.AddIn" /f >nul 2>nul
reg delete "HKCU\Software\Classes\PlnSurvey.AddIn" /f >nul 2>nul
reg delete "HKCU\Software\Classes\CLSID\{6E0B1B52-3C0B-4B7E-9E5E-5B0F2B7C4A11}" /f >nul 2>nul
del /q "%LOCALAPPDATA%\PlnSurvey\PlnSurvey.dll" "%LOCALAPPDATA%\PlnSurvey\logo_pln.png" "%LOCALAPPDATA%\PlnSurvey\jalan_sumba.bin" 2>nul
rmdir "%LOCALAPPDATA%\PlnSurvey" 2>nul
echo Add-in sumbaDrawing sudah dilepas.
pause
