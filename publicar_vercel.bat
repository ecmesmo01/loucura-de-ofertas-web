@echo off
title Publicar Loucura de Ofertas na Vercel
chcp 65001 > nul
cd /d "%~dp0"
echo ============================================================
echo   PUBLICAR PORTAL NA VERCEL (100%% GRATIS)
echo ============================================================
echo.
echo 1. Se for sua primeira vez, uma aba do navegador abrira para login gratuito.
echo 2. Responda 'Y' (Sim) para as perguntas padrao.
echo.
echo Iniciando deploy...
echo.
call npx -y vercel whoami >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo Login necessario na Vercel. Abrindo autenticacao...
    call npx -y vercel login
)
call npx -y vercel --prod
echo.
pause
