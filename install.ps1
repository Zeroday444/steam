
$ErrorActionPreference = "Stop"

$Repo = "Zeroday444/steam"
$ExeName = "SteamSetup.exe"
$InstallDir = "$env:LOCALAPPDATA\SteamInstaller"

Write-Host "Installation en cours..." -ForegroundColor Cyan

$Release = Invoke-RestMethod `
    -Uri "https://api.github.com/repos/$Repo/releases/latest"

$Asset = $Release.assets |
    Where-Object { $_.name -eq $ExeName } |
    Select-Object -First 1

if (-not $Asset) {
    throw "SteamSetup.exe introuvable dans les releases GitHub."
}

New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null

Invoke-WebRequest `
    -Uri $Asset.browser_download_url `
    -OutFile "$InstallDir\$ExeName"

Write-Host "Telechargement termine !" -ForegroundColor Green

Start-Process "$InstallDir\$ExeName"
