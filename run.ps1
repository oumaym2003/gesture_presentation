param(
    [switch]$SkipInstall,
    [switch]$InstallOnly
)

$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$pythonExe = Join-Path $projectRoot ".venv\Scripts\python.exe"

if (-not (Test-Path $pythonExe)) {
    Write-Host "[INFO] Virtual environment not found, creating .venv..."
    py -m venv (Join-Path $projectRoot ".venv")
}

if (-not $SkipInstall) {
    Write-Host "[INFO] Upgrading pip..."
    & $pythonExe -m pip install --upgrade pip

    Write-Host "[INFO] Installing dependencies..."
    & $pythonExe -m pip install opencv-python mediapipe pyautogui
}

if ($InstallOnly) {
    Write-Host "[INFO] Install step finished."
    exit 0
}

Write-Host "[INFO] Starting application..."
& $pythonExe (Join-Path $projectRoot "main.py")
