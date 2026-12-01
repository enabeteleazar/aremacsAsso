#!/bin/bash

cd "$(dirname "$0")/.." || exit 1

PIDFILE="serve.pid"

if [ ! -f "$PIDFILE" ]; then
    echo "Aremacs n'est pas démarré."
    exit 0
fi

PID=$(cat "$PIDFILE")

if kill -0 "$PID" 2>/dev/null; then
    kill "$PID"
    echo "Aremacs arrêté."
else
    echo "Le processus n'existe plus."
fi

rm -f "$PIDFILE"
