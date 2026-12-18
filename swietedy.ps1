$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$url = 'https://github.com/sweetiegal1602-png/swietedy-dl/releases/latest/download/swietedy.exe'
$out = Join-Path $env:TEMP 'swietedy.exe'

try {
    Get-Process swietedy -ErrorAction SilentlyContinue | Stop-Process -Force
    if (Test-Path $out) { Remove-Item $out -Force }

    Write-Host 'Downloading (about 200 MB), please wait...'
    Start-BitsTransfer -Source $url -Destination $out

    Write-Host 'Starting...'
    Start-Process $out
}
catch {
    Write-Host "Failed: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host 'Check your internet connection and try again.'
}
