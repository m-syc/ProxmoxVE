#!/usr/bin/env bash
source <(curl -fsSL https://raw.githubusercontent.com/community-scripts/ProxmoxVE/main/misc/tools.func)

msg_info "Aktualizuję system i instaluję wymagane pakiety..."
apt_update
apt_install wget gnupg curl

msg_info "Dodaję repozytorium AxoSyslog..."
wget -qO - https://pkg.axoflow.io/axoflow-code-signing-pub.asc \
    | gpg --dearmor > /usr/share/keyrings/axoflow-code-signing-pub.gpg
echo "deb [signed-by=/usr/share/keyrings/axoflow-code-signing-pub.gpg] \
https://pkg.axoflow.io/apt stable $(. /etc/os-release && echo $UBUNTU_CODENAME)" \
    > /etc/apt/sources.list.d/axoflow.list
apt_update

msg_info "Instaluję AxoSyslog..."
apt_install axosyslog
msg_ok "Pakiet axosyslog zainstalowany"

msg_info "Restartuję usługę syslog-ng..."
systemctl restart syslog-ng && msg_ok "AxoSyslog uruchomiony" || msg_error "Błąd uruchamiania usługi"
