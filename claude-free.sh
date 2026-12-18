#!/bin/bash
# Запуск Claude Code через локальный FreeLLMAPI, только для этой сессии.
# Основной ~/.claude/settings.json не меняется. Ключ читается из локальной БД роутера.
DB="$HOME/Claude Code/freellmapi/server/data/freeapi.db"
KEY=$(sqlite3 "$DB" "select value from settings where key='unified_api_key'")
if [ -z "$KEY" ]; then echo "unified key не найден, роутер инициализирован?" >&2; exit 1; fi
if ! curl -s -o /dev/null -m 3 http://127.0.0.1:3001/; then echo "FreeLLMAPI не запущен на :3001" >&2; exit 1; fi
export ANTHROPIC_BASE_URL="http://localhost:3001"
export ANTHROPIC_AUTH_TOKEN="$KEY"
export ANTHROPIC_MODEL="${FREE_MODEL:-auto}"
export ANTHROPIC_DEFAULT_OPUS_MODEL="$ANTHROPIC_MODEL"
export ANTHROPIC_DEFAULT_SONNET_MODEL="$ANTHROPIC_MODEL"
export ANTHROPIC_DEFAULT_HAIKU_MODEL="$ANTHROPIC_MODEL"
exec claude "$@"
