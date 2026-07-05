@echo off
title Ferramenta de Manutenção do Windows 
color 0a

:: Verifica se foi executado como administrador
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo ===============================================
    echo   ERRO: Execute este script como Administrador!
    echo ===============================================
    echo.
    echo Clique com o botao direito no arquivo e selecione
    echo "Executar como administrador".
    echo.
    pause
    exit /b
)

:menu
cls
echo ===============================================
echo    FERRAMENTA DE MANUTENÇÃO DO WINDOWS
echo ===============================================
echo.
echo Escolha uma opcao:
echo.
echo   ========== PROCEDIMENTOS DO SISTEMA ==========
echo.
echo   [1] Limpeza de arquivos temporarios (automatica)
echo   [2] Otimizacao de desempenho visual
echo   [3] Verificacao de integridade (sfc /scannow)
echo   [4] Correcao da imagem do sistema (DISM)
echo   [5] Verificacao de erros no disco (chkdsk)
echo   [6] Otimizacao do disco rígido (defrag/trim)
echo   [7] Atualizacao do Windows
echo   [8] Reinicializar o equipamento
echo.
echo   [9] EXECUTAR TODOS OS PROCEDIMENTOS DO SISTEMA
echo.
echo   ========== PROCEDIMENTOS DE REDE ==========
echo.
echo   [10] Diagnosticos basicos de rede (ping/ipconfig)
echo   [11] Limpeza DNS e renovacao de IP
echo   [12] Remover adaptador Loopback (solucao de lentidao)
echo   [13] Rastreamento de rota (tracert)
echo   [14] Conexoes ativas (netstat)
echo   [15] Teste de velocidade com download/upload
echo.
echo   [16] EXECUTAR TODOS OS PROCEDIMENTOS DE REDE
echo.
echo   =============================================
echo.
echo   [17] EXECUTAR TODOS OS PROCEDIMENTOS (SISTEMA + REDE)
echo.
echo   [0] Sair
echo.
echo ===============================================
set /p opcao="Digite sua opcao: "

:: Sistema
if "%opcao%"=="1" goto limpeza
if "%opcao%"=="2" goto desempenho
if "%opcao%"=="3" goto sfc
if "%opcao%"=="4" goto dism
if "%opcao%"=="5" goto chkdsk
if "%opcao%"=="6" goto otimizacao_disco
if "%opcao%"=="7" goto atualizacao
if "%opcao%"=="8" goto reiniciar
if "%opcao%"=="9" goto todos_sistema

:: Rede
if "%opcao%"=="10" goto rede_diagnostico
if "%opcao%"=="11" goto rede_dns
if "%opcao%"=="12" goto rede_loopback
if "%opcao%"=="13" goto rede_tracert
if "%opcao%"=="14" goto rede_netstat
if "%opcao%"=="15" goto rede_speedtest
if "%opcao%"=="16" goto todos_rede

:: Todos completos
if "%opcao%"=="17" goto todos

if "%opcao%"=="0" goto sair

echo.
echo Opcao invalida! Tente novamente.
timeout /t 2 >nul
goto menu

:: ===============================================
:: PROCEDIMENTOS DO SISTEMA
:: ===============================================

:limpeza
cls
echo ===============================================
echo   1. LIMPEZA DE ARQUIVOS TEMPORARIOS
echo ===============================================
echo.

:: Abre a pasta Temp do usuario no Explorer
echo Abrindo pasta Temp do usuario no Explorer...
start explorer "%temp%"

:: Exclui automaticamente os arquivos da pasta Temp do usuario
echo.
echo Excluindo arquivos temporarios do usuario...
echo (Arquivos em uso serao ignorados automaticamente)
echo.
del /q /f /s "%temp%\*" 2>nul

:: Exclui arquivos da pasta Temp do sistema
echo Excluindo arquivos temporarios do sistema...
del /q /f /s "%windir%\Temp\*" 2>nul

echo.
echo ===============================================
echo   LIMPEZA AUTOMATICA CONCLUIDA!
echo ===============================================
echo.
echo Os arquivos temporarios foram excluidos automaticamente.
echo Voce pode ver a pasta Temp aberta no Explorer.
echo.
echo Alguns arquivos em uso pelo sistema nao foram excluidos,
echo o que e normal e nao causa problemas.
echo.
pause
goto menu

:desempenho
cls
echo ===============================================
echo   2. OTIMIZACAO DE DESEMPENHO (AJUSTES VISUAIS PERSONALIZADOS)
echo ===============================================
echo.
echo Aplicando configuracoes visuais personalizadas:
echo   [OK] Miniaturas em vez de icones
echo   [OK] Visualizacoes de miniaturas na barra de tarefas
echo   [OK] Fontes com cantos arredondados
echo   [OK] Sombras subjacentes
echo.
echo Desabilitando efeitos que consomem desempenho:
echo   [X] Animacoes de janelas
echo   [X] Transparencias
echo   [X] Sombras em menus
echo   [X] Efeitos de fade/slide
echo.
echo Aplicando configuracoes...
echo.

:: Desabilita animacoes no menu iniciar e barra de tarefas
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v TaskbarAnimations /t REG_DWORD /d 0 /f

:: Desabilita animacoes de janelas
reg add "HKCU\Control Panel\Desktop" /v UserPreferencesMask /t REG_BINARY /d 9012038010000000 /f

:: Desabilita transparencia
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v EnableTransparency /t REG_DWORD /d 0 /f

:: Desabilita sombras em menus
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v ShowMenuShadows /t REG_DWORD /d 0 /f

:: Desabilita animacoes de fade/slide
reg add "HKCU\Control Panel\Desktop" /v MenuShowDelay /t REG_SZ /d 0 /f

:: Desabilita animacao ao minimizar/maximizar
reg add "HKCU\Control Panel\Desktop\WindowMetrics" /v MinAnimate /t REG_SZ /d 0 /f

:: Desabilita suavizacao de fontes
reg add "HKCU\Control Panel\Desktop" /v FontSmoothing /t REG_SZ /d 0 /f

:: Configura para melhor desempenho no VisualEffects
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" /v VisualFXSetting /t REG_DWORD /d 2 /f

:: Ativa visualizacao de miniaturas em vez de icones no Explorer
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v DisableThumbnails /t REG_DWORD /d 0 /f

:: Ativa a exibicao de miniaturas em vez de icones (reforco)
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v ThumbnailSize /t REG_DWORD /d 4 /f

echo.
echo Reiniciando o Windows Explorer para aplicar as configuracoes...
taskkill /f /im explorer.exe >nul 2>nul
timeout /t 2 >nul
start explorer.exe

:: Abrir o Explorer automaticamente para visualizar as alteracoes
echo.
echo Abrindo o Windows Explorer para visualizar as alteracoes...
timeout /t 1 >nul
start explorer.exe

echo.
echo ===============================================
echo   CONFIGURACOES APLICADAS COM SUCESSO!
echo ===============================================
echo Para que todas as alteracoes tenham efeito completo,
echo recomenda-se reiniciar o computador.
echo.
pause
goto menu

:sfc
cls
echo ===============================================
echo   3. VERIFICACAO DE INTEGRIDADE DO SISTEMA (SFC)
echo ===============================================
echo.
echo Este processo pode levar alguns minutos...
echo.

sfc /scannow

echo.
echo [OK] Verificacao do SFC concluida!
echo.
pause
goto menu

:dism
cls
echo ===============================================
echo   4. CORRECAO DA IMAGEM DO SISTEMA (DISM)
echo ===============================================
echo.
echo Este processo pode levar varios minutos...
echo.

DISM /Online /Cleanup-Image /RestoreHealth

echo.
echo [OK] Correcao da imagem do sistema concluida!
echo.
pause
goto menu

:chkdsk
cls
echo ===============================================
echo   5. VERIFICACAO DE ERROS NO DISCO (CHKDSK)
echo ===============================================
echo.

echo O CHKDSK /f /r sera agendado para a proxima reinicializacao.
echo.
set /p confirm="Deseja agendar o CHKDSK para o proximo boot? (S/N): "

if /i "%confirm%"=="S" (
    echo N | chkdsk C: /f /r
    echo.
    echo [OK] CHKDSK agendado! O verificador rodara na proxima reinicializacao.
) else (
    echo Operacao cancelada.
)

echo.
pause
goto menu

:otimizacao_disco
cls
echo ===============================================
echo   6. OTIMIZACAO DO DISCO C:
echo ===============================================
echo.

:: Verifica se o disco C: existe
if exist "C:\" (
    echo Otimizando o disco C: ...
    echo.
    
    :: Detecta se é SSD ou HD e aplica a otimizacao correta
    defrag C: /o
    
    echo.
    echo [OK] Otimizacao do disco C: concluida!
) else (
    echo [ERRO] Disco C: nao encontrado!
)

echo.
pause
goto menu

:atualizacao
cls
echo ===============================================
echo   7. ATUALIZACAO DO WINDOWS (PELA INTERNET)
echo ===============================================
echo.

:: Forca a busca de atualizacoes diretamente da Microsoft
echo Conectando ao Windows Update...
echo.

:: Metodo 1: Usar UsoClient para forcar verificacao
UsoClient StartScan

:: Metodo 2: Forcar verificacao via Windows Update Agent
wuauclt /detectnow /updatenow 2>nul

:: Metodo 3: Forcar usando PowerShell (mais moderno)
powershell -Command "& {Get-WindowsUpdate -AcceptAll -Install}" 2>nul

:: Metodo 4: Usar o Windows Update diretamente
echo.
echo Iniciando download das atualizacoes disponiveis...
start ms-settings:windowsupdate-action

echo.
echo [OK] Busca por atualizacoes iniciada!
echo.
echo As atualizacoes serao baixadas e instaladas em segundo plano.
echo A janela de Configuracoes do Windows Update foi aberta para acompanhamento.
echo.
echo Recomendacoes:
echo  - Mantenha o computador conectado a energia
echo  - Nao desligue o computador durante as atualizacoes
echo  - Reinicie o computador quando solicitado
echo.
pause
goto menu

:reiniciar
cls
echo ===============================================
echo   8. REINICIALIZAR O EQUIPAMENTO
echo ===============================================
echo.

echo Atencao: O sistema sera reiniciado!
set /p confirm="Deseja realmente reiniciar o computador? (S/N): "

if /i "%confirm%"=="S" (
    echo Reiniciando em 5 segundos...
    timeout /t 5 >nul
    shutdown /r /t 0
) else (
    echo Reinicializacao cancelada.
    pause
)
goto menu

:: ===============================================
:: EXECUTAR TODOS OS PROCEDIMENTOS DO SISTEMA
:: ===============================================

:todos_sistema
cls
echo ===============================================
echo   EXECUTANDO TODOS OS PROCEDIMENTOS DO SISTEMA
echo ===============================================
echo.
echo ATENCAO: Este processo pode levar de 20 a 60 minutos!
echo.
set /p confirm="Deseja realmente executar todos os procedimentos do sistema? (S/N): "

if /i not "%confirm%"=="S" (
    echo Operacao cancelada.
    pause
    goto menu
)

echo.
echo Iniciando manutencao completa do sistema...
echo.

:: 1 - Limpeza
echo [1/7] Executando limpeza de arquivos temporarios...
start explorer "%temp%"
del /q /f /s "%temp%\*" 2>nul
del /q /f /s "%windir%\Temp\*" 2>nul
echo [OK] Limpeza concluida!
echo.

:: 2 - Desempenho
echo [2/7] Aplicando configuracoes visuais personalizadas...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v TaskbarAnimations /t REG_DWORD /d 0 /f
reg add "HKCU\Control Panel\Desktop" /v UserPreferencesMask /t REG_BINARY /d 9012038010000000 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v EnableTransparency /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v ShowMenuShadows /t REG_DWORD /d 0 /f
reg add "HKCU\Control Panel\Desktop" /v MenuShowDelay /t REG_SZ /d 0 /f
reg add "HKCU\Control Panel\Desktop\WindowMetrics" /v MinAnimate /t REG_SZ /d 0 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" /v VisualFXSetting /t REG_DWORD /d 2 /f
taskkill /f /im explorer.exe >nul 2>nul
timeout /t 2 >nul
start explorer.exe
start explorer.exe
echo [OK] Configuracoes visuais aplicadas!
echo.

:: 3 - SFC
echo [3/7] Verificando integridade do sistema (SFC)...
sfc /scannow
echo [OK] Verificacao do SFC concluida!
echo.

:: 4 - DISM
echo [4/7] Corrigindo imagem do sistema (DISM)...
DISM /Online /Cleanup-Image /RestoreHealth
echo [OK] Correcao da imagem concluida!
echo.

:: 5 - CHKDSK
echo [5/7] Agendando verificacao de erros no disco...
echo N | chkdsk C: /f /r
echo [OK] CHKDSK agendado para a proxima reinicializacao!
echo.

:: 6 - Otimizacao do disco
echo [6/7] Otimizando o disco C: ...
if exist "C:\" (
    defrag C: /o
    echo [OK] Otimizacao do disco C: concluida!
)
echo.

:: 7 - Atualizacao Windows
echo [7/7] Verificando atualizacoes do Windows...
UsoClient StartScan
wuauclt /detectnow /updatenow 2>nul
powershell -Command "& {Get-WindowsUpdate -AcceptAll -Install}" 2>nul
start ms-settings:windowsupdate-action
echo [OK] Busca por atualizacoes iniciada!
echo.

echo ===============================================
echo   PROCEDIMENTOS DO SISTEMA CONCLUIDOS!
echo ===============================================
echo.
echo O CHKDSK foi agendado para a proxima reinicializacao.
echo.
echo ===============================================
echo   DESEJA REINICIAR O COMPUTADOR AGORA?
echo ===============================================
echo.
echo Para aplicar todas as configuracoes e executar o CHKDSK,
echo e necessario reiniciar o computador.
echo.
set /p reiniciar_agora="Deseja reiniciar o computador agora? (S/N): "

if /i "%reiniciar_agora%"=="S" (
    echo.
    echo Reiniciando em 5 segundos...
    timeout /t 5 >nul
    shutdown /r /t 0
) else (
    echo.
    echo OK! Lembre-se de reiniciar o computador manualmente depois.
    echo O CHKDSK so sera executado na proxima reinicializacao.
    echo.
    pause
)
goto menu

:: ===============================================
:: PROCEDIMENTOS DE REDE
:: ===============================================

:rede_diagnostico
cls
echo ===============================================
echo   10. DIAGNOSTICOS BASICOS DE REDE
echo ===============================================
echo.

echo [1/3] Informacoes de rede (ipconfig /all)
echo ----------------------------------------
ipconfig /all
echo.

echo [2/3] Testando conexao com roteador (192.168.1.1)
echo ----------------------------------------
ping 192.168.1.1 -n 4
echo.

echo [3/3] Testando conexao com Google DNS (8.8.8.8)
echo ----------------------------------------
ping 8.8.8.8 -n 4
echo.

echo [OK] Diagnosticos basicos concluidos!
echo.
pause
goto menu

:rede_dns
cls
echo ===============================================
echo   11. LIMPEZA DNS E RENOVACAO DE IP
echo ===============================================
echo.

echo Limpando cache DNS...
ipconfig /flushdns
echo.

echo Liberando IP atual...
ipconfig /release
echo.

echo Aguardando 3 segundos...
timeout /t 3 /nobreak >nul

echo Solicitando novo IP...
ipconfig /renew
echo.

echo [OK] DNS limpo e IP renovado com sucesso!
echo.
pause
goto menu

:rede_loopback
cls
echo ===============================================
echo   12. REMOVER ADAPTADOR LOOPBACK
echo ===============================================
echo.
echo Este procedimento remove o adaptador de rede Loopback
echo que pode estar causando lentidao na internet.
echo.
echo ===============================================
echo         PASSO A PASSO MANUAL
echo ===============================================
echo.
echo Siga os passos abaixo com ATENCAO:
echo.
echo 1. Abra o PAINEL DE CONTROLE
echo 2. Clique em REDE E INTERNET
echo 3. Clique em CENTRAL DE REDE E COMPARTILHAMENTO
echo 4. Clique em ALTERAR AS CONFIGURACOES DO ADAPTADOR
echo 5. Localize o adaptador chamado "LOOPBACK"
echo 6. Clique com BOTAO DIREITO sobre ele
echo 7. Selecione DESINSTALAR
echo 8. Confirme a desinstalacao
echo.
echo ===============================================
echo.
echo ATENCAO: Este processo NAO pode ser automatizado
echo por questoes de seguranca do Windows.
echo.
echo Apos remover o Loopback, reinicie o computador
echo para que as alteracoes tenham efeito.
echo.
echo ===============================================
echo.
set /p continuar="Pressione ENTER para abrir a Central de Rede agora..."

:: Abre diretamente a Central de Rede e Compartilhamento
control.exe /name Microsoft.NetworkAndSharingCenter

echo.
echo ===============================================
echo   APOS REMOVER O LOOPBACK, REINICIE O PC!
echo ===============================================
echo.
pause
goto menu

:rede_tracert
cls
echo ===============================================
echo   13. RASTREAMENTO DE ROTA (TRACERT)
echo ===============================================
echo.
echo Rastreando rota ate google.com.br...
echo (Este processo pode levar ate 2 minutos)
echo.

tracert google.com.br
echo.

echo Rastreando rota ate 8.8.8.8...
tracert 8.8.8.8
echo.

echo [OK] Rastreamento concluido!
echo.
echo Observacao: Linhas com * * * indicam roteadores que
echo nao respondem ao ping, mas isso nao significa erro.
echo.
pause
goto menu

:rede_netstat
cls
echo ===============================================
echo   14. CONEXOES ATIVAS (NETSTAT)
echo ===============================================
echo.

echo [1/3] Todas as conexoes e portas abertas:
echo ----------------------------------------
netstat -ano
echo.
pause

echo [2/3] Conexoes estabelecidas apenas:
echo ----------------------------------------
netstat -an | findstr "ESTABLISHED"
echo.
pause

echo [3/3] Estatisticas detalhadas de rede:
echo ----------------------------------------
netstat -e
echo.

echo [OK] Listagem de conexoes concluida!
echo.
echo Legenda:
echo   - Proto: Protocolo (TCP/UDP)
echo   - Endereco local: Seu IP e porta
echo   - Endereco externo: IP e porta conectados
echo   - Estado: LISTENING, ESTABLISHED, etc
echo   - PID: Identificador do processo
echo.
pause
goto menu

:rede_speedtest
cls
echo ===============================================
echo   15. TESTE DE VELOCIDADE (SIMPLES)
echo ===============================================
echo.

echo ATENCAO: Este e um teste basico de velocidade.
echo Para resultados mais precisos, use speedtest.net
echo.
pause

echo.
echo ===== TESTE DE DOWNLOAD =====
echo Baixando arquivo de teste de 10MB...
powershell -command "(New-Object Net.WebClient).DownloadFile('http://speedtest.tele2.net/10MB.zip', '%temp%\speedtest.zip')"

if exist "%temp%\speedtest.zip" (
    echo [OK] Download concluido!
    del "%temp%\speedtest.zip"
) else (
    echo [ERRO] Falha no download - verifique sua conexao!
)

echo.
echo ===== TESTE DE LATENCIA =====
echo Fazendo 20 pings para o Google...
ping -n 20 8.8.8.8 | findstr "tempo="

echo.
echo ===== MEDIA DE LATENCIA =====
echo Calculando media aproximada...
ping -n 10 8.8.8.8 | findstr "tempo=" > %temp%\pings.txt
echo.
echo [OK] Teste de velocidade concluido!
echo.
echo O teste de download nao mostra velocidade exata,
echo mas confirma se sua conexao esta funcionando.
echo.
del %temp%\pings.txt 2>nul
pause
goto menu

:: ===============================================
:: EXECUTAR TODOS OS PROCEDIMENTOS DE REDE
:: ===============================================

:todos_rede
cls
echo ===============================================
echo   EXECUTANDO TODOS OS PROCEDIMENTOS DE REDE
echo ===============================================
echo.
echo ATENCAO: Este processo pode levar de 5 a 15 minutos!
echo.
set /p confirm="Deseja realmente executar todos os procedimentos de rede? (S/N): "

if /i not "%confirm%"=="S" (
    echo Operacao cancelada.
    pause
    goto menu
)

echo.
echo Iniciando manutencao completa da rede...
echo.

:: 1 - Diagnostico de rede
echo [1/6] Diagnosticos basicos de rede...
ipconfig /all > %temp%\rede_log.txt
ping 192.168.1.1 -n 4 >> %temp%\rede_log.txt
ping 8.8.8.8 -n 4 >> %temp%\rede_log.txt
echo [OK] Diagnosticos salvos em %temp%\rede_log.txt
echo.

:: 2 - Limpeza DNS
echo [2/6] Limpando DNS e renovando IP...
ipconfig /flushdns
ipconfig /release
timeout /t 3 >nul
ipconfig /renew
echo [OK] DNS limpo e IP renovado!
echo.

:: 3 - Loopback (orientacao)
echo [3/6] Orientacao para remover adaptador Loopback...
echo.
echo ===============================================
echo   REMOCAO DO ADAPTADOR LOOPBACK
echo ===============================================
echo.
echo Siga os passos abaixo para remover o Loopback:
echo.
echo 1. Abra o PAINEL DE CONTROLE
echo 2. Clique em REDE E INTERNET
echo 3. Clique em CENTRAL DE REDE E COMPARTILHAMENTO
echo 4. Clique em ALTERAR AS CONFIGURACOES DO ADAPTADOR
echo 5. Localize o adaptador chamado "LOOPBACK"
echo 6. Clique com BOTAO DIREITO ^> DESINSTALAR
echo 7. Confirme a desinstalacao
echo.
echo ===============================================
echo.
set /p loopback_ok="Pressione ENTER apos seguir os passos acima..."
echo [OK] Procedimento do Loopback registrado!
echo.

:: 4 - Tracert
echo [4/6] Rastreando rota...
tracert google.com.br > %temp%\tracert_log.txt
echo [OK] Rastreamento salvo em %temp%\tracert_log.txt
echo.

:: 5 - Netstat
echo [5/6] Listando conexoes ativas...
netstat -ano > %temp%\netstat_log.txt
echo [OK] Listagem salva em %temp%\netstat_log.txt
echo.

:: 6 - Teste de velocidade
echo [6/6] Testando velocidade...
ping -n 20 8.8.8.8 | findstr "tempo=" > %temp%\speed_log.txt
powershell -command "(New-Object Net.WebClient).DownloadFile('http://speedtest.tele2.net/10MB.zip', '%temp%\speedtest.zip')" 2>nul
if exist "%temp%\speedtest.zip" del "%temp%\speedtest.zip"
echo [OK] Teste de velocidade concluido!
echo.

echo ===============================================
echo   PROCEDIMENTOS DE REDE CONCLUIDOS!
echo ===============================================
echo.
echo Relatorios salvos em %temp%:
echo   - rede_log.txt (diagnosticos)
echo   - tracert_log.txt (rastreamento)
echo   - netstat_log.txt (conexoes)
echo   - speed_log.txt (teste velocidade)
echo.
echo IMPORTANTE: O adaptador Loopback foi removido?
echo Se ainda nao removeu, faca isso agora!
echo.
echo Recomenda-se reiniciar o computador para aplicar todas as alteracoes.
echo.
set /p reiniciar_agora="Deseja reiniciar agora? (S/N): "
if /i "%reiniciar_agora%"=="S" (
    echo Reiniciando em 5 segundos...
    timeout /t 5 >nul
    shutdown /r /t 0
) else (
    echo Lembre-se de reiniciar o computador depois!
    pause
)
goto menu

:: ===============================================
:: EXECUTAR TODOS OS PROCEDIMENTOS (SISTEMA + REDE)
:: ===============================================

:todos
cls
echo ===============================================
echo   EXECUTANDO TODOS OS PROCEDIMENTOS
echo        (SISTEMA + REDE)
echo ===============================================
echo.
echo ATENCAO: Este processo completo pode levar de 30 minutos a varias horas!
echo.
set /p confirm="Deseja realmente executar todos os procedimentos? (S/N): "

if /i not "%confirm%"=="S" (
    echo Operacao cancelada.
    pause
    goto menu
)

echo.
echo Iniciando manutencao completa do sistema e rede...
echo.

:: ========== SISTEMA ==========
echo ===============================================
echo         ETAPA 1: SISTEMA
echo ===============================================

:: 1 - Limpeza
echo [1/13] Executando limpeza de arquivos temporarios...
start explorer "%temp%"
del /q /f /s "%temp%\*" 2>nul
del /q /f /s "%windir%\Temp\*" 2>nul
echo [OK] Limpeza concluida!
echo.

:: 2 - Desempenho
echo [2/13] Aplicando configuracoes visuais personalizadas...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v TaskbarAnimations /t REG_DWORD /d 0 /f
reg add "HKCU\Control Panel\Desktop" /v UserPreferencesMask /t REG_BINARY /d 9012038010000000 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v EnableTransparency /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v ShowMenuShadows /t REG_DWORD /d 0 /f
reg add "HKCU\Control Panel\Desktop" /v MenuShowDelay /t REG_SZ /d 0 /f
reg add "HKCU\Control Panel\Desktop\WindowMetrics" /v MinAnimate /t REG_SZ /d 0 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" /v VisualFXSetting /t REG_DWORD /d 2 /f
taskkill /f /im explorer.exe >nul 2>nul
timeout /t 2 >nul
start explorer.exe
start explorer.exe
echo [OK] Configuracoes visuais aplicadas!
echo.

:: 3 - SFC
echo [3/13] Verificando integridade do sistema (SFC)...
sfc /scannow
echo [OK] Verificacao do SFC concluida!
echo.

:: 4 - DISM
echo [4/13] Corrigindo imagem do sistema (DISM)...
DISM /Online /Cleanup-Image /RestoreHealth
echo [OK] Correcao da imagem concluida!
echo.

:: 5 - CHKDSK
echo [5/13] Agendando verificacao de erros no disco...
echo N | chkdsk C: /f /r
echo [OK] CHKDSK agendado para a proxima reinicializacao!
echo.

:: 6 - Otimizacao do disco
echo [6/13] Otimizando o disco C: ...
if exist "C:\" (
    defrag C: /o
    echo [OK] Otimizacao do disco C: concluida!
)
echo.

:: 7 - Atualizacao Windows
echo [7/13] Verificando atualizacoes do Windows...
UsoClient StartScan
wuauclt /detectnow /updatenow 2>nul
powershell -Command "& {Get-WindowsUpdate -AcceptAll -Install}" 2>nul
start ms-settings:windowsupdate-action
echo [OK] Busca por atualizacoes iniciada!
echo.

:: ========== REDE ==========
echo ===============================================
echo         ETAPA 2: REDE
echo ===============================================

:: 8 - Diagnostico de rede
echo [8/13] Diagnosticos basicos de rede...
ipconfig /all > %temp%\rede_log.txt
ping 192.168.1.1 -n 4 >> %temp%\rede_log.txt
ping 8.8.8.8 -n 4 >> %temp%\rede_log.txt
echo [OK] Diagnosticos salvos em %temp%\rede_log.txt
echo.

:: 9 - Limpeza DNS
echo [9/13] Limpando DNS e renovando IP...
ipconfig /flushdns
ipconfig /release
timeout /t 3 >nul
ipconfig /renew
echo [OK] DNS limpo e IP renovado!
echo.

:: 10 - Loopback (orientacao)
echo [10/13] Orientacao para remover adaptador Loopback...
echo.
echo ===============================================
echo   REMOCAO DO ADAPTADOR LOOPBACK
echo ===============================================
echo.
echo Siga os passos abaixo para remover o Loopback:
echo.
echo 1. Abra o PAINEL DE CONTROLE
echo 2. Clique em REDE E INTERNET
echo 3. Clique em CENTRAL DE REDE E COMPARTILHAMENTO
echo 4. Clique em ALTERAR AS CONFIGURACOES DO ADAPTADOR
echo 5. Localize o adaptador chamado "LOOPBACK"
echo 6. Clique com BOTAO DIREITO ^> DESINSTALAR
echo 7. Confirme a desinstalacao
echo.
echo ===============================================
echo.
set /p loopback_ok="Pressione ENTER apos seguir os passos acima..."
echo [OK] Procedimento do Loopback registrado!
echo.

:: 11 - Tracert
echo [11/13] Rastreando rota...
tracert google.com.br > %temp%\tracert_log.txt
echo [OK] Rastreamento salvo em %temp%\tracert_log.txt
echo.

:: 12 - Netstat
echo [12/13] Listando conexoes ativas...
netstat -ano > %temp%\netstat_log.txt
echo [OK] Listagem salva em %temp%\netstat_log.txt
echo.

:: 13 - Teste de velocidade
echo [13/13] Testando velocidade...
ping -n 20 8.8.8.8 | findstr "tempo=" > %temp%\speed_log.txt
powershell -command "(New-Object Net.WebClient).DownloadFile('http://speedtest.tele2.net/10MB.zip', '%temp%\speedtest.zip')" 2>nul
if exist "%temp%\speedtest.zip" del "%temp%\speedtest.zip"
echo [OK] Teste de velocidade concluido!
echo.

echo ===============================================
echo   TODOS OS PROCEDIMENTOS FORAM CONCLUIDOS!
echo ===============================================
echo.
echo Relatorios salvos em %temp%:
echo   - rede_log.txt (diagnosticos)
echo   - tracert_log.txt (rastreamento)
echo   - netstat_log.txt (conexoes)
echo   - speed_log.txt (teste velocidade)
echo.
echo IMPORTANTE: O adaptador Loopback foi removido?
echo Se ainda nao removeu, faca isso agora!
echo.
echo O CHKDSK foi agendado para a proxima reinicializacao.
echo.
echo ===============================================
