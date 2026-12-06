@echo off
setlocal enabledelayedexpansion
title KRYPTOS // SYSTEM LOCK
mode con: cols=100 lines=35

:: --- блокировка диспетчера и реестра ---
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v DisableTaskMgr /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v DisableRegistryTools /t REG_DWORD /d 1 /f >nul 2>&1

:: --- цветовые фазы ---
set "colors=0C 0E 0A 0B 09 0D 0C"
set "i=0"
for %%c in (%colors%) do (
    set /a i+=1
    set "col!i!=%%c"
)

:: --- анимация заголовка ---
cls
call :paint 4
echo.
call :typewriter "        K R Y P T O S   //   S Y S T E M   L O C K"
echo.
call :paint 2
echo   +==============================================================================================+
echo   ^|                                                                                              ^|
call :paint 6
echo   ^|      В С Е   Ф А Й Л Ы   З А Ш И Ф Р О В А Н Ы                                                 ^|
echo   ^|                                                                                              ^|
call :paint 3
echo   ^|      Ключ дешифрования хранится на удалённом узле.                                             ^|
echo   ^|      Перезагрузка, безопасный режим и восстановление не помогут.                              ^|
echo   ^|                                                                                              ^|
call :paint 5
echo   ^|      Оплата:  0.05 BTC                                                                        ^|
echo   ^|      Адрес:   bc1qxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx                                          ^|
echo   ^|      Контакт: unlock@onionmail.org                                                            ^|
echo   ^|                                                                                              ^|
call :paint 2
echo   +==============================================================================================+
echo.
call :paint 7
echo                   [ СИСТЕМА ОЖИДАЕТ ВВОДА КЛЮЧА ]
echo.

:: --- цикл ввода ---
:lock
call :paint 6
set /p "key=  ВВЕДИТЕ КЛЮЧ >> "
if /i "%key%"=="KRYPTO-9F3A-2024" (
    call :paint 2
    echo.
    call :typewriter "  КЛЮЧ ПРИНЯТ. ДЕШИФРОВКА..."
    timeout /t 2 >nul
    reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v DisableTaskMgr /t REG_DWORD /d 0 /f >nul 2>&1
    reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v DisableRegistryTools /f >nul 2>&1
    call :typewriter "  СИСТЕМА РАЗБЛОКИРОВАНА."
    timeout /t 2 >nul
    exit /b
) else (
    call :paint 4
    echo.
    call :typewriter "  НЕВЕРНЫЙ КЛЮЧ. ПОВТОРИТЕ."
    timeout /t 2 >nul
    cls
    goto :lock
)

:: --- смена цвета ---
:paint
set /a idx=%1
if "!col%idx%!"=="" set idx=1
color !col%idx%!
exit /b

:: --- посимвольный вывод ---
:typewriter
set "text=%~1"
set "out="
for /l %%p in (1,1,200) do (
    if "!text:~%%p,1!"=="" goto :done
    set "out=!out!!text:~%%p,1!"
    <nul set /p "=!out!"
    ping -n 1 -w 15 127.0.0.1 >nul
    set "out="
    <nul set /p "=!text:~%%p,1!"
)
:done
echo.
exit /b
