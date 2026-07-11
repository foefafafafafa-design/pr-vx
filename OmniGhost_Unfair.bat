@echo off
title THE OMNI-GHOST UNFAIR 2026 - [GOD MODE ACTIVATED]
color 0c

:: ตรวจสอบสิทธิ์ Admin
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [!] ERROR: โปรดคลิกขวาเเล้วเลือก "Run as Administrator"
    pause
    exit
)

echo ======================================================
echo    THE OMNI-GHOST UNFAIR : ABSOLUTE COMBAT TWEAK
echo ======================================================
echo [STATUS] OVERCLOCKING INPUT & NETWORK... LETS GO!
echo.

:: 1. Elite Kernel & Animation Fix (รีตัวไวสัสๆ / สับไม้ออกรัว)
echo [+] Tuning Animation & Kernel Response...
bcdedit /set disabledynamictick yes >nul 2>&1
bcdedit /set useplatformtick yes >nul 2>&1
bcdedit /set tscsyncpolicy Enhanced >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v "SystemResponsiveness" /t REG_DWORD /d 0 /f >nul 2>&1

:: 2. Critical Hit Mastery (คริหน้า-หลัง-ข้าง ลั่นทุกดอก)
:: บีบการส่งข้อมูลเมาส์ให้ถี่เเละเเม่นยำที่สุดเพื่อจิกมุมหัวศัตรู
echo [+] Optimizing 360-Degree Critical Hitbox...
reg add "HKLM\SYSTEM\CurrentControlSet\Services\mouclass\Parameters" /v "MouseDataQueueSize" /t REG_DWORD /d 16 /f >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Services\kbdclass\Parameters" /v "KeyboardDataQueueSize" /t REG_DWORD /d 16 /f >nul 2>&1
reg add "HKCU\Control Panel\Mouse" /v "MouseSensitivity" /t REG_SZ /d "10" /f >nul 2>&1

:: 3. The Ghost Desync V4 (ตัวเเปลก / วาร์ป / หัวเเข็งเหี้ยๆ)
:: บีบการส่ง Packet เน็ตให้แกว่งในระดับที่เซิร์ฟเวอร์จับไม่ได้เเต่ภาพเราจะไหล
echo [+] Activating Ghost Desync (Hardened Head Mode)...
netsh int tcp set global autotuninglevel=disabled >nul 2>&1
netsh int tcp set global chimney=disabled >nul 2>&1
netsh int tcp set global initialrto=400 >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v "NetworkThrottlingIndex" /t REG_DWORD /d 4294967295 /f >nul 2>&1
powershell -Command "Set-NetOffloadSetting -PacketCoalescingFilter Disabled" >nul 2>&1

:: 4. Extreme Response (กดปุ่มติดไว / รีตัวไวไม่สตั๊น)
echo [+] Tuning Key Response for X-Macro...
reg add "HKCU\Control Panel\Accessibility\Keyboard Response" /v "AutoRepeatDelay" /t REG_SZ /d "140" /f >nul 2>&1
reg add "HKCU\Control Panel\Accessibility\Keyboard Response" /v "AutoRepeatRate" /t REG_SZ /d "10" /f >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Control\PriorityControl" /v "Win32PrioritySeparation" /t REG_DWORD /d 38 /f >nul 2>&1

:: 5. Flush & Cleanup (ล้างขยะเพื่อ FPS นิ่งๆ)
echo [+] Finalizing Omni-Ghost...
ipconfig /flushdns >nul 2>&1
del /s /f /q %temp%\*.* >nul 2>&1

echo.
echo ======================================================
echo   [SUCCESS] บรรลุวิชา "OMNI-GHOST UNFAIR" เรียบร้อย!
echo   *ต้อง "RESTART PC" ทันที เพื่อความโกงระดับปีศาจ*
echo ======================================================
pause