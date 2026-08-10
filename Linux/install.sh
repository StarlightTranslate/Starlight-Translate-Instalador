#!/usr/bin/env bash
set -e

APP_NAME="Starlight Launcher"
APP_ID="starlight-translate"
INSTALL_DIR="$HOME/.local/share/$APP_ID"
ICON_DIR="$HOME/.local/share/icons/hicolor/256x256/apps"
DESKTOP_DIR="$HOME/.local/share/applications"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Instalando $APP_NAME em $INSTALL_DIR ..."

mkdir -p "$INSTALL_DIR" "$ICON_DIR" "$DESKTOP_DIR"

# Copia tudo (dll, dependências, pasta img etc.) pra uma pasta fixa do usuário,
# em vez de depender de onde essa pastinha publicada foi extraída/baixada.
cp -r "$SCRIPT_DIR"/. "$INSTALL_DIR"/

# Ícone no tema padrão do sistema (precisa ser .png)
if [ -f "$INSTALL_DIR/img/icon-app/Sophie.png" ]; then
    cp "$INSTALL_DIR/img/icon-app/Sophie.png" "$ICON_DIR/$APP_ID.png"
fi

# Atalho no menu de aplicativos
cat > "$DESKTOP_DIR/$APP_ID.desktop" <<EOF
[Desktop Entry]
Name=$APP_NAME
Exec=dotnet "$INSTALL_DIR/Starlight-Translate-instaler-Linux.dll"
Icon=$APP_ID
Type=Application
Categories=Game;Utility;
Terminal=false
StartupWMClass=Starlight_Translate_instaler_Linux
EOF

chmod +x "$DESKTOP_DIR/$APP_ID.desktop"

update-desktop-database "$DESKTOP_DIR" 2>/dev/null || true
gtk-update-icon-cache -f "$HOME/.local/share/icons/hicolor" 2>/dev/null || true

echo "Instalado! Procure por '$APP_NAME' no menu de aplicativos."
echo "(Se o ícone não aparecer na hora, é só relogar ou reiniciar o menu — o cache de ícones do sistema demora um pouco pra atualizar.)"
