#!/bin/bash

cd "$(dirname "$0")/.." || exit 1

PIDFILE="serve.pid"

if [ -f "$PIDFILE" ] && kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
    echo "Aremacs est déjà démarré."
    exit 0
fi

rm -f "$PIDFILE"

nohup ./node_modules/.bin/serve . -l tcp://0.0.0.0:5194 \
    > serve.log 2>&1 < /dev/null &

echo $! > "$PIDFILE"

echo "Aremacs démarré (PID: $(cat "$PIDFILE"))"
