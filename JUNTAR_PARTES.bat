@echo off
cd /d "%~dp0"
echo Juntando 4 partes em DevMesh_Portable_Offline_Protegido.zip...
copy /b DevMesh_Portable_Offline_Protegido.zip.001 + DevMesh_Portable_Offline_Protegido.zip.002 + DevMesh_Portable_Offline_Protegido.zip.003 + DevMesh_Portable_Offline_Protegido.zip.004 "DevMesh_Portable_Offline_Protegido.zip"
if %errorlevel% neq 0 (
    echo [ERRO] Falha ao juntar as partes. Verifique se todos os arquivos .001..004 estao nesta pasta.
    pause
    exit /b 1
)
echo.
echo [OK] Arquivo reconstruido: DevMesh_Portable_Offline_Protegido.zip
echo Extraia com 7-Zip ou WinRAR usando a senha informada.
pause