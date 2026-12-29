@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

REM 脚本所在目录就是“短剧工作区”
set "ROOT=%~dp0"
if "%ROOT:~-1%"=="\" set "ROOT=%ROOT:~0,-1%"

echo 工作目录：%ROOT%
echo.

REM 先创建两个项目根目录
if not exist "%ROOT%\短剧模板库" mkdir "%ROOT%\短剧模板库"
if not exist "%ROOT%\我要救西域" mkdir "%ROOT%\我要救西域"

REM =========================
REM 短剧模板库
REM =========================

call :CreateMarkdown "%ROOT%\短剧模板库\README.md" "README.md"
call :CreateMarkdown "%ROOT%\短剧模板库\00_项目初始化说明.md" "00_项目初始化说明.md"
call :CreateMarkdown "%ROOT%\短剧模板库\01_项目总览模板.md" "01_项目总览模板.md"
call :CreateMarkdown "%ROOT%\短剧模板库\02_分镜规范模板.md" "02_分镜规范模板.md"
call :CreateMarkdown "%ROOT%\短剧模板库\03_人物档案模板.md" "03_人物档案模板.md"
call :CreateMarkdown "%ROOT%\短剧模板库\04_世界观设定模板.md" "04_世界观设定模板.md"
call :CreateMarkdown "%ROOT%\短剧模板库\05_故事总纲模板.md" "05_故事总纲模板.md"
call :CreateMarkdown "%ROOT%\短剧模板库\06_情节总表模板.md" "06_情节总表模板.md"
call :CreateMarkdown "%ROOT%\短剧模板库\07_分集组合表模板.md" "07_分集组合表模板.md"
call :CreateMarkdown "%ROOT%\短剧模板库\08_通用审核清单.md" "08_通用审核清单.md"

REM =========================
REM 《我要救西域》项目目录
REM =========================

set "PROJECT=%ROOT%\我要救西域"

call :CreateDir "%PROJECT%\01_世界观与历史设定"
call :CreateDir "%PROJECT%\02_人物档案"
call :CreateDir "%PROJECT%\03_时间线"
call :CreateDir "%PROJECT%\04_故事大纲"
call :CreateDir "%PROJECT%\05_情节索引"
call :CreateDir "%PROJECT%\06_场景剧本"
call :CreateDir "%PROJECT%\07_素材与考据"
call :CreateDir "%PROJECT%\08_审核记录"
call :CreateDir "%PROJECT%\09_分集组合"

call :CreateMarkdown "%PROJECT%\README.md" "README.md"
call :CreateMarkdown "%PROJECT%\00_项目总览.md" "00_项目总览.md"
call :CreateMarkdown "%PROJECT%\01_世界观与历史设定\01_世界观总览.md" "01_世界观总览.md"
call :CreateMarkdown "%PROJECT%\01_世界观与历史设定\02_项目特殊规则.md" "02_项目特殊规则.md"
call :CreateMarkdown "%PROJECT%\02_人物档案\人物档案索引.md" "人物档案索引.md"
call :CreateMarkdown "%PROJECT%\03_时间线\时间线总表.md" "时间线总表.md"
call :CreateMarkdown "%PROJECT%\04_故事大纲\01_故事总纲.md" "01_故事总纲.md"
call :CreateMarkdown "%PROJECT%\05_情节索引\情节总表.md" "情节总表.md"
call :CreateMarkdown "%PROJECT%\06_场景剧本\S001_地府投胎.md" "S001_地府投胎.md"
call :CreateMarkdown "%PROJECT%\06_场景剧本\S002_黄麟出生.md" "S002_黄麟出生.md"
call :CreateMarkdown "%PROJECT%\06_场景剧本\S003_记忆危机.md" "S003_记忆危机.md"
call :CreateMarkdown "%PROJECT%\07_素材与考据\考据索引.md" "考据索引.md"
call :CreateMarkdown "%PROJECT%\08_审核记录\历史逻辑审核清单.md" "历史逻辑审核清单.md"
call :CreateMarkdown "%PROJECT%\09_分集组合\分集组合表.md" "分集组合表.md"
call :CreateMarkdown "%PROJECT%\99_变更日志.md" "99_变更日志.md"

echo.
echo 目录和 Markdown 文件检查完成。
echo.
echo 注意：脚本不会初始化 Git，也不会覆盖已有文件。
echo 如需初始化 Git，请分别在两个项目目录中运行 git init。
echo.
pause
exit /b

REM =========================
REM 子程序：创建目录
REM =========================

:CreateDir
if not exist "%~1" (
    mkdir "%~1"
    echo [新建目录] %~1
) else (
    echo [目录已存在] %~1
)
goto :eof

REM =========================
REM 子程序：创建空 Markdown 文件
REM 仅在不存在时写入一行文件名
REM =========================

:CreateMarkdown
if not exist "%~1" (
    set "FILE_DIR=%~dp1"
    if not exist "!FILE_DIR!" mkdir "!FILE_DIR!"

    >"%~1" echo # %~2
    echo [新建文件] %~1
) else (
    echo [文件已存在] %~1
)
goto :eof
