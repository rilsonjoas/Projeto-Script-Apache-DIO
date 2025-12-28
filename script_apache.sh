#!/bin/bash

# ==============================================================================
# Script de Provisionamento de Servidor Web (Apache2)
# Descrição: Atualiza o sistema, instala Apache/Unzip e implanta uma aplicação web.
# Sistema Operacional: Debian 13 (Compatível com Debian/Ubuntu)
# ==============================================================================

echo "Iniciando o provisionamento do servidor..."

# Variáveis para fácil manutenção
REPO_URL="https://github.com/denilsonbonatti/linux-site-dio/archive/refs/heads/main.zip"
TMP_DIR="/tmp"
WEB_DIR="/var/www/html"

# 1. Atualizar o Servidor
# O flag -y confirma automaticamente as perguntas do apt
echo "Atualizando o sistema..."
apt-get update
apt-get upgrade -y

# 2. Instalar Apache2 e Unzip
# O apt verifica automaticamente se já está instalado. Se estiver, ele apenas avisa e segue.
echo "Instalando dependências (Apache2 e Unzip)..."
apt-get install apache2 unzip -y

# 3. Baixar e Configurar a Aplicação
echo "Baixando e copiando os arquivos da aplicação..."

# Entra no diretório temporário
cd "$TMP_DIR"

# Baixa o arquivo zip (o wget geralmente vem no Debian, mas se falhar, instale: apt install wget)
wget "$REPO_URL" -O main.zip

# Descompacta o arquivo (o flag -o sobrescreve sem perguntar)
unzip -o main.zip

# 4. Copiar arquivos para o diretório do Apache
# Limpa o diretório padrão do Apache (remove o index.html padrão do Debian) para evitar conflitos
echo "Limpando diretório padrão do Apache..."
rm -rf "$WEB_DIR"/*

# Copia o conteúdo descompactado para a pasta do servidor web
# Nota: O zip extrai uma pasta chamada 'linux-site-dio-main', copiamos o conteúdo de dentro dela
cp -R linux-site-dio-main/* "$WEB_DIR"

# 5. Reiniciar o serviço para garantir que as alterações surtam efeito
echo "Reiniciando o serviço Apache..."
systemctl enable apache2
systemctl restart apache2

# 6. Limpeza de arquivos temporários
echo "Limpando arquivos temporários..."
rm -f "$TMP_DIR/main.zip"
rm -rf "$TMP_DIR/linux-site-dio-main"

echo "Provisionamento finalizado com sucesso!"
echo "Acesse o IP da sua VM no navegador para testar."