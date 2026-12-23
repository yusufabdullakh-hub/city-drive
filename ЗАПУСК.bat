@echo off
chcp 65001 >nul
cd /d "%~dp0"
where python >nul 2>nul
if %errorlevel%==0 (
  echo Запускаю сервер на http://localhost:8765 ...
  start "" http://localhost:8765/
  python -m http.server 8765 --bind 127.0.0.1
) else (
  echo Python не найден, открываю index.html напрямую.
  start "" "%~dp0index.html"
)
