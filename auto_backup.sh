#!/bin/bash

cd /workspaces/FUNDAMENTOS-Y-ALGORITMIA-PARA-INTELIGENCIA-ARTIFICIAL

# Añadir todos los cambios
git add .

# Ver si hay cambios pendientes
if git diff --cached --quiet; then
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] No hay cambios para guardar."
  exit 0
fi

# Crear mensaje de commit con fecha y hora
msg="Backup automático: $(date '+%Y-%m-%d %H:%M:%S')"
echo "$msg"

git commit -m "$msg"
git push origin main
