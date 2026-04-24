@echo off
echo "::: Backup/Resore saves for GreenHell ::::::::::::::::::::::::::::::::::::::::::::::::: Oxymoron ::: Mar 2023 :::"
set currDir=%1
if "%currDir%"=="" set currDir=%~dp0
set currDir=%currDir%userdata\120327869\815370\remote\
echo Target Dir: %currDir%

set destDir=%2
if "%destDir%"=="" set destDir=%currDir%
echo Destination Dir: %destDir%

set backupFolder=bkp
echo %backupFolder%

for /f "tokens=2 delims==" %%a in ('wmic OS Get localdatetime /value') do set "dt=%%a"
set "YY=%dt:~2,2%" & set "YYYY=%dt:~0,4%" & set "MM=%dt:~4,2%" & set "DD=%dt:~6,2%"
set "HH=%dt:~8,2%" & set "Min=%dt:~10,2%" & set "Sec=%dt:~12,2%"
rem set "fullstamp=%YYYY%-%MM%-%DD%_%HH%-%Min%-%Sec%"
set "fullstamp=%YYYY%-%MM%-%DD%_%HH%-%Min%"
echo Timestamp: %fullstamp%

:menu
echo "::: Please select an option :::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::"
echo 1 - Backup to Time-Stamp folder
echo 2 - Backup to Mode-Level folder
echo 3 - Restore from Time-Stamp folder
echo 4 - Restore from Mode-Level folder
echo 9 - Exit
choice /n /c:123456789 /M "Choose an option: "
GOTO LABEL-%ERRORLEVEL%

:LABEL-1 BackupAll
    echo "::: Backup files to BKP dir :::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::"
	
	set bkpDir=%backupFolder%\%fullstamp%
	echo %bkpDir%
	xcopy %currDir%\SPSlot*.sav* %destDir%\%bkpDir%\*.* /v
	
    PAUSE
goto menu
:LABEL-2 Backup
    echo "::: Backup files to Mode-Level dir :::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
	set modeName=Survive
    set /p modeName="Enter mode name (press Enter for default [Survive])=> "
	echo Mode: %modeName%
	
	set diffName=Welcome
    set /p diffName="Enter level name (press Enter for default [Welcome])=> "
	echo Level: %diffName%
	
	set custTxt=%fullstamp%
    set /p custTxt="Enter additional label (press Enter for default <timestamp>)=> "
	echo Label: %custTxt%
	
	set bkpDir=%modeName%-%diffName%-%custTxt%
	echo Dir to save: %bkpDir%
	if exist %bkpDir%\*.sav* (
		set timeDir=%bkpDir%\%fullstamp%
		echo ::: !!! ::: There are files in the folder [%bkpDir%]
		echo ::: !!! ::: Back up to timestamp dir: %timeDir%
		mkdir %timeDir%
		move %currDir%%bkpDir%\SPSlot*.sav* %destDir%%timeDir%
	)

	xcopy %currDir%SPSlot*.sav* %destDir%%bkpDir%\*.* /v
    PAUSE
goto menu
:LABEL-3 RestoreBkp
    echo "::: Restore files from backup dir :::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::"
	set modeName=Survive
    set /p modeName="Enter time stamp (YYYY-MM-DD_hh-mm, e.g. 2025-10-13_16-37)=> "
	rem echo Mode: %modeName%
	set bkpDir=%modeName%
	echo Restore from dir: %bkpDir%
	echo You are going to override current files in: %currDir%
	echo From dir: %destDir%%backupFolder%\%bkpDir%\
	set /p prompt=Are You Sure?[y/n]: 
	if not %prompt%==y goto menu

	xcopy %destDir%%backupFolder%\%bkpDir%\SPSlot*.sav* %currDir%*.* /v
	
	del %currDir%*.nfo
	echo "Restored time: %fullstamp%" >%currDir%bkp_%bkpDir%.nfo

    PAUSE
goto menu
:LABEL-4 RestoreMode
    echo "::: Restore files from Mode-Level dir :::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::"
	set modeName=Survive
    set /p modeName="Enter mode name (press Enter for default [Survive])=> "
	echo Mode: %modeName%
	
	set diffName=Welcome
    set /p diffName="Enter level name (press Enter for default [Welcome])=> "
	echo Level: %diffName%
	
	set custTxt=
    set /p custTxt="Enter additional text or timestamp (YYYY-MM-DD_hh-mm, e.g. 2025-10-13_16-37)=> "
	echo Level: %custTxt%
	
	set bkpDir=%modeName%-%diffName%-%custTxt%
	echo Restore from dir: %bkpDir%
	echo You are going to override current files in: %currDir%
	set /p prompt=Are You Sure?[y/n]: 
	if not %prompt%==y goto menu

	xcopy %destDir%%bkpDir%\SPSlot*.sav* %currDir%*.* /v
	
	del %currDir%*.nfo
	echo "Restore time: %fullstamp%">%currDir%%bkpDir%.nfo

    PAUSE
goto menu
:LABEL-9 EX
    echo ":::::::::::::::::::::::: Green Hell Forever!!! Happy Gaming! :-) :::::::::::::::::::::::::::::::::::::::"