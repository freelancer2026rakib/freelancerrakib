@echo off
title One Point Voter Finder
echo ================================
echo   One Point Voter Finder
echo   Developed by Freelancer Rakib
echo ================================
echo.
echo App চালু হচ্ছে... অপেক্ষা করুন।
echo.

:: Check Python
python --version >nul 2>&1
if %errorlevel% == 0 (
    echo Python পাওয়া গেছে! Server চালু হচ্ছে...
    start "" "http://localhost:8765"
    timeout /t 2 /nobreak >nul
    python -m http.server 8765
) else (
    py --version >nul 2>&1
    if %errorlevel% == 0 (
        echo Python পাওয়া গেছে! Server চালু হচ্ছে...
        start "" "http://localhost:8765"
        timeout /t 2 /nobreak >nul
        py -m http.server 8765
    ) else (
        echo Python পাওয়া যায়নি!
        echo.
        echo Python download করুন: https://www.python.org/downloads/
        echo Download করার পর আবার START_APP.bat চালান।
        pause
    )
)
