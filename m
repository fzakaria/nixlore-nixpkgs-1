From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.aiosqlite: 0.20.0 -> 0.21.0
Date: Wed, 19 Feb 2025 20:55:44 +0000
Message-ID: <380339.c2669739871@nixpkgs.nixlore.dev>
In-Reply-To: <380339@nixpkgs.nixlore.dev>
References: <380339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380339#issuecomment-2669739871
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 380339`

---
### `x86_64-linux`

  :fast_forward: 10 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- python312Packages.bentoml
- python312Packages.bentoml.dist
- python312Packages.ormar
- python312Packages.ormar.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.ormar
- python313Packages.ormar.dist

  :x: 38 packages failed to build:

- gallia
- gallia.dist
- music-assistant
- music-assistant.dist
- python312Packages.hydrogram
- python312Packages.hydrogram.dist
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint-duckdb
- python312Packages.langgraph-checkpoint-duckdb.dist
- python312Packages.langgraph-checkpoint-sqlite
- python312Packages.langgraph-checkpoint-sqlite.dist
- python312Packages.langgraph.dist
- python312Packages.reflex
- python312Packages.reflex.dist
- python312Packages.starlette-admin
- python312Packages.starlette-admin.dist
- python312Packages.ypy-websocket
- python312Packages.ypy-websocket.dist
- python313Packages.asyncua
- python313Packages.asyncua.dist
- python313Packages.flask-sqlalchemy-lite
- python313Packages.flask-sqlalchemy-lite.dist
- python313Packages.hydrogram
- python313Packages.hydrogram.dist
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-checkpoint-sqlite.dist
- python313Packages.opcua-widgets
- python313Packages.opcua-widgets.dist
- python313Packages.reflex
- python313Packages.reflex.dist
- python313Packages.starlette-admin
- python313Packages.starlette-admin.dist
- python313Packages.ypy-websocket
- python313Packages.ypy-websocket.dist
- theharvester
- theharvester.dist
- wapiti
- wapiti.dist

  :white_check_mark: 125 packages built:

- heisenbridge
- heisenbridge.dist
- home-assistant-component-tests.hassio
- home-assistant-component-tests.homeassistant_green
- home-assistant-component-tests.homeassistant_hardware
- home-assistant-component-tests.homeassistant_sky_connect
- home-assistant-component-tests.homeassistant_yellow
- home-assistant-component-tests.otbr
- home-assistant-component-tests.unifiprotect
- home-assistant-component-tests.zha
- home-assistant-custom-components.xiaomi_gateway3
- instawow
- instawow.dist
- litestar (python312Packages.litestar)
- litestar.dist (python312Packages.litestar.dist)
- matrix-zulip-bridge
- matrix-zulip-bridge.dist
- netexec
- netexec.dist
- opcua-client-gui
- opcua-client-gui.dist
- oterm
- oterm.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- python312Packages.aiohttp-client-cache
- python312Packages.aiohttp-client-cache.dist
- python312Packages.aiosqlite
- python312Packages.aiosqlite.dist
- python312Packages.asyncua
- python312Packages.asyncua.dist
- python312Packages.bellows
- python312Packages.bellows.dist
- python312Packages.flask-security
- python312Packages.flask-security.dist
- python312Packages.flask-sqlalchemy-lite
- python312Packages.flask-sqlalchemy-lite.dist
- python312Packages.mautrix (python312Packages.mautrix-appservice)
- python312Packages.mautrix.dist (python312Packages.mautrix-appservice.dist)
- python312Packages.mayim
- python312Packages.mayim.dist
- python312Packages.opcua-widgets
- python312Packages.opcua-widgets.dist
- python312Packages.orm
- python312Packages.orm.dist
- python312Packages.polyfactory
- python312Packages.polyfactory.dist
- python312Packages.sqlalchemy-mixins
- python312Packages.sqlalchemy-mixins.dist
- python312Packages.uiprotect
- python312Packages.uiprotect.dist
- python312Packages.universal-silabs-flasher
- python312Packages.universal-silabs-flasher.dist
- python312Packages.weaviate-client
- python312Packages.weaviate-client.dist
- python312Packages.zha
- python312Packages.zha-quirks
- python312Packages.zha-quirks.dist
- python312Packages.zha.dist
- python312Packages.zigpy
- python312Packages.zigpy-cc
- python312Packages.zigpy-cc.dist
- python312Packages.zigpy-deconz
- python312Packages.zigpy-deconz.dist
- python312Packages.zigpy-xbee
- python312Packages.zigpy-xbee.dist
- python312Packages.zigpy-zboss
- python312Packages.zigpy-zboss.dist
- python312Packages.zigpy-zigate
- python312Packages.zigpy-zigate.dist
- python312Packages.zigpy-znp
- python312Packages.zigpy-znp.dist
- python312Packages.zigpy.dist
- python313Packages.aiohttp-client-cache
- python313Packages.aiohttp-client-cache.dist
- python313Packages.aiosqlite
- python313Packages.aiosqlite.dist
- python313Packages.bellows
- python313Packages.bellows.dist
- python313Packages.langgraph-checkpoint-duckdb
- python313Packages.langgraph-checkpoint-duckdb.dist
- python313Packages.litestar
- python313Packages.litestar.dist
- python313Packages.mautrix (python313Packages.mautrix-appservice)
- python313Packages.mautrix.dist (python313Packages.mautrix-appservice.dist)
- python313Packages.mayim
- python313Packages.mayim.dist
- python313Packages.orm
- python313Packages.orm.dist
- python313Packages.polyfactory
- python313Packages.polyfactory.dist
- python313Packages.sqlalchemy-mixins
- python313Packages.sqlalchemy-mixins.dist
- python313Packages.uiprotect
- python313Packages.uiprotect.dist
- python313Packages.universal-silabs-flasher
- python313Packages.universal-silabs-flasher.dist
- python313Packages.weaviate-client
- python313Packages.weaviate-client.dist
- python313Packages.zha
- python313Packages.zha-quirks
- python313Packages.zha-quirks.dist
- python313Packages.zha.dist
- python313Packages.zigpy
- python313Packages.zigpy-cc
- python313Packages.zigpy-cc.dist
- python313Packages.zigpy-deconz
- python313Packages.zigpy-deconz.dist
- python313Packages.zigpy-xbee
- python313Packages.zigpy-xbee.dist
- python313Packages.zigpy-zboss
- python313Packages.zigpy-zboss.dist
- python313Packages.zigpy-zigate
- python313Packages.zigpy-zigate.dist
- python313Packages.zigpy-znp
- python313Packages.zigpy-znp.dist
- python313Packages.zigpy.dist
- unifi-protect-backup
- unifi-protect-backup.dist
- witnessme
- witnessme.dist
- zigpy-cli
- zigpy-cli.dist
