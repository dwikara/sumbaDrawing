@echo off
setlocal
rem Memasang add-in sumbaDrawing untuk pengguna ini saja (tidak perlu admin).
tasklist /fi "imagename eq VISIO.EXE" | find /i "VISIO.EXE" >nul && (echo Tutup Visio dulu, lalu jalankan lagi. & pause & exit /b 1)
set "T=%LOCALAPPDATA%\PlnSurvey"
set "G={6E0B1B52-3C0B-4B7E-9E5E-5B0F2B7C4A11}"
set "C=HKCU\Software\Classes"
if not exist "%T%" mkdir "%T%"
copy /y "%~dp0PlnSurvey.dll" "%T%\" >nul || goto gagal
reg add "%C%\PlnSurvey.AddIn" /ve /d "sumbaDrawing" /f >nul || goto gagal
reg add "%C%\PlnSurvey.AddIn\CLSID" /ve /d "%G%" /f >nul || goto gagal
reg add "%C%\CLSID\%G%" /ve /d "sumbaDrawing" /f >nul || goto gagal
reg add "%C%\CLSID\%G%\ProgId" /ve /d "PlnSurvey.AddIn" /f >nul || goto gagal
set "I=%C%\CLSID\%G%\InprocServer32"
reg add "%I%" /ve /d "mscoree.dll" /f >nul || goto gagal
reg add "%I%" /v ThreadingModel /d "Both" /f >nul || goto gagal
reg add "%I%" /v Class /d "PlnSurvey.AddIn" /f >nul || goto gagal
reg add "%I%" /v Assembly /d "PlnSurvey, Version=0.1.0.0, Culture=neutral, PublicKeyToken=null" /f >nul || goto gagal
reg add "%I%" /v RuntimeVersion /d "v4.0.30319" /f >nul || goto gagal
reg add "%I%" /v CodeBase /d "file:///%T:\=/%/PlnSurvey.dll" /f >nul || goto gagal
set "A=HKCU\Software\Microsoft\Visio\Addins\PlnSurvey.AddIn"
reg add "%A%" /v FriendlyName /d "sumbaDrawing" /f >nul || goto gagal
reg add "%A%" /v Description /d "Gambar survey jaringan PLN" /f >nul || goto gagal
reg add "%A%" /v LoadBehavior /t REG_DWORD /d 3 /f >nul || goto gagal
echo Selesai. Buka Visio, lalu lihat tab "sumbaDrawing".
pause
exit /b 0
:gagal
echo Pemasangan gagal.
pause
exit /b 1
