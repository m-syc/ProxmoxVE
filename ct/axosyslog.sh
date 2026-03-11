#!/usr/bin/env bash
# Copyright (c) 2023-2026 TwojeImię
# License: MIT | https://github.com/community-scripts/ProxmoxVE/raw/main/LICENSE
source <(curl -fsSL https://raw.githubusercontent.com/community-scripts/ProxmoxVE/main/misc/build.func)

APP="Axosyslog"
var_cpu="2"
var_ram="2048"
var_disk="8"
var_os="debian"
var_version="12"
var_unprivileged="1"  # unprivileged container

header_info "$APP"
variables
color
catch_errors

function update_script() {
  header_info "Aktualizacja $APP"
  check_container_storage
  check_container_resources
  if ! pct exec "$CTID" -- systemctl is-active --quiet syslog-ng; then
    msg_error "Brak działającej instalacji AxoSyslog!"
  fi
  msg_info "Aktualizuję AxoSyslog w kontenerze $CTID..."
  pct exec "$CTID" -- bash -c "apt_update && apt_upgrade && msg_ok 'Aktualizacja zakończona' || msg_error 'Aktualizacja nieudana'"
}

start
build_container
description
msg_ok "AxoSyslog zainstalowany i uruchomiony!"
