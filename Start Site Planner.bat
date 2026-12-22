@echo off
title Site Planner - keep this window open
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0serve.ps1"
if errorlevel 1 (
  echo.
  echo PowerShell could not start the planner - trying Python instead...
  python run.py 2>nul || py run.py
)
pause
