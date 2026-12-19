@echo off
mode con cols=32 lines=7
cls
title KeepingUpdate
setlocal enabledelayedexpansion

::主程序
reg add "HKLM\SYSTEM\Setup" /v LabConfig /t REG_SZ /d "" /f >nul 2>&1
if !errorlevel! neq 0 (
    echo 错误: 无法创建 LabConfig 注册表项!
    set aq=f
)else (
    echo LabConfig 已设置。
)

reg add "HKLM\SYSTEM\Setup\LabConfig" /v BypassTPMCheck /t REG_DWORD /d 1 /f >nul 2>&1
if !errorlevel! neq 0 (
    echo 错误: 无法设置 BypassTPMCheck!
    set aq=f
)else (
    echo BypassTPMCheck 已设置。
)

reg add "HKLM\SYSTEM\Setup\LabConfig" /v BypassSecureBootCheck /t REG_DWORD /d 1 /f >nul 2>&1
if !errorlevel! neq 0 (
    echo 错误: 无法设置 BypassSecureBootCheck!
    set aq=f
)else (
    echo BypassSecureBootCheck 已设置。
)

reg add "HKLM\SYSTEM\Setup\LabConfig" /v BypassRAMCheck /t REG_DWORD /d 1 /f >nul 2>&1
if !errorlevel! neq 0 (
    echo 错误: 无法设置 BypassRAMCheck!
    set aq=f
)else (
    echo BypassRAMCheck 已设置。
)

reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags" /v HwReqChk /t REG_SZ /d "" /f >nul 2>&1
if !errorlevel! neq 0 (
    echo 错误: 无法创建 HwReqChk 注册表项!
    set aq=f
)else (
    echo HwReqChk 已设置。
)

reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\HwReqChk" /v HwReqChkVars /t REG_MULTI_SZ /d "SQ_SecureBootCapable=TRUE\0SQ_SecureBootEnabled=TRUE\0SQ_TpmVersion=2\0SQ_RamMB=65536" /f >nul 2>&1
if !errorlevel! neq 0 (
    echo 错误: 无法设置 HwReqChkVars!
    set aq=f
)else (
    echo HwReqChkVars 已设置。
)

ping 127.0.0.1 -n 2 >nul
%0