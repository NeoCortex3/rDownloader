#!/bin/sh
# Demo-only wrapper: trusts the ephemeral demo signing key, installs the premium.to plugin into
# /config/plugins, then hands over to the stock image entrypoint with the key trusted by serve.
set -eu
TRUST="premiumto-demo-v1=__PREMIUMTO_DEMO_PUBLIC_KEY__"
if [ "${1:-}" = "serve" ]; then
    rdownloader plugin install --root /config/plugins --trusted-key "$TRUST" \
        /opt/premiumto/premiumto.rdplug >/dev/null 2>&1 || true
    exec /usr/local/bin/entrypoint.sh serve --trusted-plugin-key "$TRUST"
fi
exec /usr/local/bin/entrypoint.sh "$@"
