# Abbrechen, falls ein Schritt fehlschlägt
$ErrorActionPreference = "Stop"

Write-Host "1. Baue Angular Frontend..." -ForegroundColor Cyan
Set-Location frontend
npx ng build frontend --configuration production
Set-Location ..

Write-Host "2. Verpacke Build als ZIP..." -ForegroundColor Cyan
Compress-Archive -Path "frontend/dist/frontend/*" -DestinationPath "frontend-latest.zip" -Force

Write-Host "3. Lade ZIP in Nexus hoch..." -ForegroundColor Cyan
$nexusPass = Read-Host -Prompt "Bitte Nexus Passwort eingeben" -AsSecureString
$bstr = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($nexusPass)
$plainPass = [System.Runtime.InteropServices.Marshal]::PtrToStringAuto($bstr)

curl.exe -f -u "admin:$plainPass" --upload-file "frontend-latest.zip" "http://localhost:8090/repository/frontend-snapshots/frontend-latest.zip"

# Aufräumen der lokalen ZIP-Datei
Remove-Item "frontend-latest.zip" -Force

Write-Host "Fertig! Frontend liegt in Nexus bereit." -ForegroundColor Green
