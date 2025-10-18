@echo off
REM Run the Electricity Billing System
REM Usage: run.bat [jdbc-url] [db-user] [db-pass]

SETLOCAL

if "%~1"=="" (
  if not "%DB_URL%"=="" (
    set "DBURL=%DB_URL%"
  ) else (
    echo Usage: run.bat "jdbc:mysql://host:3306/ebilling?serverTimezone=UTC" dbuser dbpass
    exit /b 1
  )
) else (
  set "DBURL=%~1"
)

if not "%~2"=="" ( set "DBUSER=%~2" ) else if not "%DB_USER%"=="" ( set "DBUSER=%DB_USER%" ) else set "DBUSER=root"
if not "%~3"=="" ( set "DBPASS=%~3" ) else if not "%DB_PASS%"=="" ( set "DBPASS=%DB_PASS%" ) else set "DBPASS="

REM Prefer the fat jar if present
if exist build\libs\electricity-billing-system-all-%~v0.jar (
  java -jar "build\libs\electricity-billing-system-all-%~v0.jar" -Ddb.url="%DBURL%" -Ddb.user="%DBUSER%" -Ddb.pass="%DBPASS%"
  goto :eof
)

REM Try common fat-jar name
if exist build\libs\electricity-billing-system-all-1.0.0.jar (
  java -jar "build\libs\electricity-billing-system-all-1.0.0.jar" -Ddb.url="%DBURL%" -Ddb.user="%DBUSER%" -Ddb.pass="%DBPASS%"
  goto :eof
)

REM Fallback to classpath using out and lib
java -cp "out;lib/*" -Ddb.url="%DBURL%" -Ddb.user="%DBUSER%" -Ddb.pass="%DBPASS%" com.ebilling.app.Main

ENDLOCAL
@echo off
REM run.bat - start the Electricity Billing System with MySQL
REM Usage: run.bat <jdbc-url> <db-user> <db-pass>

if "%1"=="" (
  echo Usage: run.bat "jdbc:mysql://host:3306/ebilling?serverTimezone=UTC" dbuser dbpass
  exit /b 1
)

set DB_URL=%~1
set DB_USER=%~2
set DB_PASS=%~3

echo Starting app with DB URL: %DB_URL%
java -cp "out;lib/*" -Ddb.url="%DB_URL%" -Ddb.user="%DB_USER%" -Ddb.pass="%DB_PASS%" com.ebilling.app.Main
pause
