@echo off
echo ========================================
echo 数据可视化项目部署到GitHub
echo ========================================
echo.

REM 检查Git是否安装
git --version >nul 2>&1
if errorlevel 1 (
    echo 错误: Git未安装或不在PATH中
    echo 请先安装Git: https://git-scm.com/
    pause
    exit /b 1
)

echo 1. 初始化Git仓库...
git init

REM 检查是否已存在远程仓库
git remote get-url origin >nul 2>&1
if errorlevel 1 (
    echo 2. 添加远程仓库地址...
    git remote add origin https://github.com/xiaoruirui170/ZR.git
) else (
    echo 2. 更新远程仓库地址...
    git remote set-url origin https://github.com/xiaoruirui170/ZR.git
)

echo 3. 添加所有文件到暂存区...
git add .

echo 4. 提交更改...
git commit -m "feat: 添加数据可视化网页 - 红绿色渐变主题和动态效果"

echo 5. 推送到GitHub仓库...
echo 注意: 如果是第一次推送，可能需要设置上游分支
git push -u origin main

if errorlevel 1 (
    echo 尝试推送到master分支...
    git push -u origin master
)

echo.
echo ========================================
echo 部署完成！
echo 项目地址: https://github.com/xiaoruirui170/ZR
echo ========================================
pause