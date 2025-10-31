@echo off
REG ADD "HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v "DisableTaskMgr" /t REG_DWORD /d "1" /f
echo Gestione attivita' disabilitata.
color 0c
title Blocco Applicazioni Definitivo

echo.
echo ===========================================
echo   AVVERTIMENTO: Questo script blocchera' tutte le applicazioni non di sistema e Microsoft Edge.
echo   Se non sai cosa stai facendo, chiudi questa finestra adesso.
echo ===========================================
echo.
pause

REM Esegui questo script come amministratore se non lo e' gia'
if not "%~1"=="admin" (
    powershell -Command "Start-Process -FilePath '%~f0' -Verb RunAs -ArgumentList 'admin'"
    exit /b
)

echo.
echo Blocco delle app in corso...

REM Abilita il criterio "Non eseguire programmi specificati" per l'utente corrente (HKCU)
reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v DisallowRun /t REG_DWORD /d 1 /f
reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer\DisallowRun" /ve /t REG_SZ /d "" /f

REM Blocco di Microsoft Edge (Richiede HKLM, che richiede permessi di Amministratore)
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\MicrosoftEdge" /v PreventAccessToMicrosoftEdge /t REG_DWORD /d 1 /f

echo.
echo Le modifiche sono state applicate al Registro di sistema.
echo Riavvio dell'interfaccia utente (explorer.exe) in corso per rendere effettive le modifiche...

REM Termina e riavvia il processo explorer.exe per applicare le policy immediatamente
taskkill /f /im explorer.exe
start explorer.exe

echo.
echo Operazione completata. Prova ad aprire un'app.
pause


