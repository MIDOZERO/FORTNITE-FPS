@echo off
:: REM Set the title of the console window
TITLE [ Install IBRPRIDE Power ]

:: REM Set the size of the console window
mode con: cols=60 lines=10

:: REM Set the text color to green on black
COLOR 2

:: REM Display a logo for the script
echo     ________  ____     ____  ____  ________  ______
echo    /  _/ __ )/ __ \   / __ \/ __ \/  _/ __ \/ ____/
echo    / // __  / /_/ /  / /_/ / /_/ // // / / / __/   
echo  _/ // /_/ / _, _/  / ____/ _, _// // /_/ / /___   
echo /___/_____/_/ 1_1  /_/   /_/ 1_/___/_____/_____/ 



:: REM Download the power plan and registry files
echo Installing power plan...
powershell Invoke-WebRequest "https://cdn.discordapp.com/attachments/1081377680664039555/1103979059643424839/HighestPerformance.pow" -OutFile "C:\power.pow"
timeout 3 >nul
powershell Invoke-WebRequest "https://cdn.discordapp.com/attachments/1081377680664039555/1106893957620842537/9_Registry_Tweaks.reg" -OutFile "C:\9_Registry_Tweaks.reg"

:: REM Import the power plan file
echo Importing power plan...
powercfg /d 77777777-1111-1111-1111-777777777777 >nul 2>&1
powercfg -import "C:\power.pow" 77777777-1111-1111-1111-777777777777 >nul

echo Set the imported power plan as active
timeout 2 >nul
powercfg -SETACTIVE 77777777-1111-1111-1111-777777777777 >nul

:: REM Change the name of the power plan
powercfg -changename scheme_current "Power Scheme" "Power scheme optimized for optimal latency and performance | By @IBRPRIDE"

:: REM Apply registry tweaks from the downloaded file
echo Applying registry tweaks...
regedit /s "C:\9_Registry_Tweaks.reg"
timeout 2 >nul
:: REM Delete the downloaded files
del /q /f "C:\power.pow"
del /q /f "C:\9_Registry_Tweaks.reg"

echo Force a Group Policy update
gpupdate /force

:: REM Set the size of the console window
mode con: cols=60 lines=10

:: REM Clear the console window
CLS

:: REM Open the Power Options control panel so the user can check the newly installed power plan
echo Checking power plan...
powercfg.cpl

:: REM Wait for 10 seconds
timeout 15 >nul

:: REM Clear the console window
CLS

echo Open a web page in the default browser
start https://www.ibrpride.com 

echo Exit the script
exit