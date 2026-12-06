@echo off
setlocal enabledelayedexpansion
title 模具配件出入库 - 局域网服务
cd /d "%~dp0"

if exist "模具配件出入库.exe" goto runexe

rem ---- 没有 exe 时，找一个真正可用的 Python（自动排除微软商店的占位程序）----
set "PY="
python -c "import sys" >nul 2>nul && set "PY=python"
if not defined PY if exist "%LOCALAPPDATA%\Programs\Python\Python313\python.exe" set "PY=%LOCALAPPDATA%\Programs\Python\Python313\python.exe"
if not defined PY if exist "%LOCALAPPDATA%\Programs\Python\Python312\python.exe" set "PY=%LOCALAPPDATA%\Programs\Python\Python312\python.exe"
if not defined PY if exist "%LOCALAPPDATA%\Programs\Python\Python311\python.exe" set "PY=%LOCALAPPDATA%\Programs\Python\Python311\python.exe"
if not defined PY if exist "%LOCALAPPDATA%\Programs\Python\Python310\python.exe" set "PY=%LOCALAPPDATA%\Programs\Python\Python310\python.exe"
if not defined PY if exist "C:/Python313/python.exe" set "PY=C:/Python313/python.exe"
if not defined PY if exist "C:/Python312/python.exe" set "PY=C:/Python312/python.exe"
if not defined PY if exist "C:/Python311/python.exe" set "PY=C:/Python311/python.exe"
if not defined PY if exist "C:/Python310/python.exe" set "PY=C:/Python310/python.exe"
if not defined PY goto nopython

echo.
echo   ============================================================
echo      模具配件出入库（局域网版）正在启动...
echo   ============================================================
echo.
echo   窗口里会显示手机访问地址，例如 http://192.168.1.23:8000
echo   本窗口关闭 = 服务停止，手机将无法访问，请保持最小化。
echo.
"%PY%" server.py --port 8000
echo.
echo   服务已停止。
pause
exit /b

:runexe
echo.
echo   ============================================================
echo      模具配件出入库（局域网版）正在启动...
echo   ============================================================
echo.
echo   窗口里会显示手机访问地址，例如 http://192.168.1.23:8000
echo   本窗口关闭 = 服务停止，手机将无法访问，请保持最小化。
echo.
"模具配件出入库.exe" --port 8000
echo.
echo   服务已停止。
pause
exit /b

:nopython
echo.
echo   [错误] 没有找到可运行的程序。
echo.
echo   本目录下应当有「模具配件出入库.exe」，直接双击它即可，
echo   不需要安装 Python。
echo.
echo   如果 exe 被删除或被杀毒软件隔离，请重新解压完整压缩包。
echo.
pause
exit /b
