@echo off
start http://127.0.0.1:5000

python -m venv env
timeout /t 3
call .\env\Scripts\activate
timeout /t 1
set "package=deezer-downloader"
@echo settin name 

pip show %package% >nul 2>&1

IF %ERRORLEVEL% EQU 0 (
    echo true
) ELSE (
    pip install deezer-downloader
)


deezer-downloader --config C:\Users\ZAnTyXY\Desktop\deezerworking\deezer-downloader-master\deezer-downloader-master\deezer_downloader\config.inf

timeout /t 5
start http://127.0.0.1:5000


pause