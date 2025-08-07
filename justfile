render-release:
    #!/bin/sh
    export FORGE_APP_ID="com.github.CardForge.Forge"
    export FORGE_URL="https://github.com/Card-Forge/forge/releases/download/forge-2.0.05/forge-installer-2.0.05.tar.bz2"
    export FORGE_SHA="5ecc0d73c042c7cb435fb75e1b96bcfe14f8b31e714061ed03976aea879bcb0c"
    export FORGE_LAUNCHER="Forge"
    envsubst '${FORGE_APP_ID} ${FORGE_URL} ${FORGE_SHA} ${FORGE_LAUNCHER}' <manifest.tmpl.yml >${FORGE_APP_ID}.yml

render-snapshot:
    #!/bin/sh
    export FORGE_APP_ID="com.github.CardForge.Forge.Snapshot"
    export FORGE_URL="https://github.com/Card-Forge/forge/releases/download/daily-snapshots/forge-installer-2.0.06-SNAPSHOT-08.07.tar.bz2"
    export FORGE_SHA="a1b91370b0f82d43ae80c7563159c1fc3f9a2bcce95fb53aeea3aeb67df09650"
    export FORGE_LAUNCHER="Forge Snapshot"
    envsubst '${FORGE_APP_ID} ${FORGE_URL} ${FORGE_SHA} ${FORGE_LAUNCHER}' <manifest.tmpl.yml >${FORGE_APP_ID}.yml

render type='release':
    if [ {{ type }} = 'release' ]; then just render-release; else just render-snapshot; fi

build-release:
    flatpak-builder --user --force-clean build-dir com.github.CardForge.Forge.yml

build-snapshot:
    flatpak-builder --user --force-clean build-dir com.github.CardForge.Forge.Snapshot.yml

build type='release':
    just render {{ type }}
    if [ {{ type }} = 'release' ]; then just build-release; else just build-snapshot; fi

install-release:
    flatpak-builder --user --install --force-clean build-dir com.github.CardForge.Forge.yml

install-snapshot:
    flatpak-builder --user --install --force-clean build-dir com.github.CardForge.Forge.Snapshot.yml

install type='release':
    just render {{ type }}
    if [ {{ type }} = 'release' ]; then just install-release; else just install-snapshot; fi

clean:
    rm -r .flatpak-builder build-dir

