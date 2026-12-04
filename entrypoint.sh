#!/bin/sh
# UUID comes from the platform env var (set in the Crane Cloud console).
# Fallback only so the container does not crash-loop before the var is set.
UUID="${UUID:-00000000-0000-4000-8000-000000000000}"
sed "s/__UUID__/${UUID}/g" /usr/local/xray/config.json.template > /usr/local/xray/config.json
exec /usr/local/xray/xray run -c /usr/local/xray/config.json
