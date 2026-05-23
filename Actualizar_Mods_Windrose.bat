@echo off
setlocal EnableDelayedExpansion

:: ==================== CONFIGURACIÓN ====================
set "URL_ZIP=https://github.com/EduardoMaia/WindroseMods/releases/download/v1.0/mods.zip"
set "EXE_NOMBRE=Windrose.exe"
:: ======================================================

echo.
echo ================================================
echo        Actualizador Windrose - v1.0
echo             Piratas de Hiboria
echo ================================================
echo.

:: Buscar carpeta del juego automáticamente
set "GAME_FOLDER="

for %%A in (
    "%ProgramFiles(x86)%\Steam\steamapps\common\Windrose"
    "%ProgramFiles%\Steam\steamapps\common\Windrose"
    "%USERPROFILE%\AppData\Local\Windrose"
) do (
    if exist "%%~A\%EXE_NOMBRE%" (
        set "GAME_FOLDER=%%~A"
        goto :encontrado
    )
)

:encontrado
if not defined GAME_FOLDER (
    echo No se encontró la carpeta de Windrose.
    echo.
    echo Arrastra la carpeta principal de Windrose sobre esta ventana y pulsa Enter.
    set /p "GAME_FOLDER="
    
    if not exist "!GAME_FOLDER!\%EXE_NOMBRE%" (
        echo ERROR: No se encontró Windrose.exe en esa ruta.
        pause
        exit /b
    )
)

echo Carpeta del juego: %GAME_FOLDER%
echo.

set "PAKS_FOLDER=%GAME_FOLDER%\R5\Content\Paks"
set "MODS_FOLDER=%PAKS_FOLDER%\~mods"

if not exist "%PAKS_FOLDER%" mkdir "%PAKS_FOLDER%"

echo Descargando mods desde GitHub...
curl -L --progress-bar -o "%TEMP%\mods.zip" "%URL_ZIP%"

if not exist "%TEMP%\mods.zip" (
    echo.
    echo ERROR: No se pudo descargar el archivo.
    echo Verifica tu conexión a internet grumete.
    pause
    exit /b
)

echo Borrando mods antiguos...
if exist "%MODS_FOLDER%" rmdir /s /q "%MODS_FOLDER%"

echo Extrayendo nuevos mods...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
"Expand-Archive -Path '%TEMP%\mods.zip' -DestinationPath '%PAKS_FOLDER%' -Force"

echo.
echo ¡Mods actualizados correctamente!
echo.

choice /C SN /M "¿Quieres iniciar Windrose ahora grumete? (S = Sí, N = No)"
if errorlevel 2 goto :fin

echo Iniciando el juego...
start "" "%GAME_FOLDER%\%EXE_NOMBRE%"

:fin
echo.
echo Listo. Puedes cerrar esta ventana grumete.
pause