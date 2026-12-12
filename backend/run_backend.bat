@echo off
setlocal
cd /d "%~dp0"

if not exist ".venv\Scripts\python.exe" (
    py -3.15 -m venv .venv
    if errorlevel 1 (
        echo Failed to create the backend virtual environment.
        exit /b 1
    )
)

".venv\Scripts\python.exe" -c "import fastapi, uvicorn, sqlalchemy, aiosqlite" >nul 2>&1
if errorlevel 1 (
    ".venv\Scripts\python.exe" -m pip install -r requirements.txt
    if errorlevel 1 (
        echo Failed to install backend dependencies.
        exit /b 1
    )
)

".venv\Scripts\python.exe" -m uvicorn app.main:app --host 127.0.0.1 --port 8000
