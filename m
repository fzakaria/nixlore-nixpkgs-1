From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mashumaro: 3.13.1 -> 3.14
Date: Thu, 31 Oct 2024 16:40:33 +0000
Message-ID: <352411.c2450337895@nixpkgs.nixlore.dev>
In-Reply-To: <352411@nixpkgs.nixlore.dev>
References: <352411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352411#issuecomment-2450337895
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 352411`

---
### `aarch64-darwin`

  :fast_forward: 5 packages marked as broken and skipped:

- exo
- exo.dist
- home-assistant-custom-components.mass
- python312Packages.homeassistant-stubs
- python312Packages.homeassistant-stubs.dist

  :x: 6 packages failed to build:

- python311Packages.python-homeassistant-analytics
- python311Packages.python-homeassistant-analytics.dist
- python312Packages.python-homeassistant-analytics
- python312Packages.python-homeassistant-analytics.dist
- vunnel
- vunnel.dist

  :white_check_mark: 164 packages built:

- dbt (python312Packages.dbt-core)
- dbt.dist (python312Packages.dbt-core.dist)
- music-assistant
- music-assistant.dist
- python311Packages.aioautomower
- python311Packages.aioautomower.dist
- python311Packages.aioelectricitymaps
- python311Packages.aioelectricitymaps.dist
- python311Packages.aiojellyfin
- python311Packages.aiojellyfin.dist
- python311Packages.aiomealie
- python311Packages.aiomealie.dist
- python311Packages.aionotion
- python311Packages.aionotion.dist
- python311Packages.aioopenexchangerates
- python311Packages.aioopenexchangerates.dist
- python311Packages.aiostreammagic
- python311Packages.aiostreammagic.dist
- python311Packages.aiotankerkoenig
- python311Packages.aiotankerkoenig.dist
- python311Packages.airgradient
- python311Packages.airgradient.dist
- python311Packages.asyncarve
- python311Packages.asyncarve.dist
- python311Packages.autarco
- python311Packages.autarco.dist
- python311Packages.dbt-adapters
- python311Packages.dbt-adapters.dist
- python311Packages.dbt-bigquery
- python311Packages.dbt-bigquery.dist
- python311Packages.dbt-common
- python311Packages.dbt-common.dist
- python311Packages.dbt-core
- python311Packages.dbt-core.dist
- python311Packages.dbt-postgres
- python311Packages.dbt-postgres.dist
- python311Packages.dbt-redshift
- python311Packages.dbt-redshift.dist
- python311Packages.dbt-snowflake
- python311Packages.dbt-snowflake.dist
- python311Packages.elgato
- python311Packages.elgato.dist
- python311Packages.fyta-cli
- python311Packages.fyta-cli.dist
- python311Packages.google-nest-sdm
- python311Packages.google-nest-sdm.dist
- python311Packages.google-photos-library-api
- python311Packages.google-photos-library-api.dist
- python311Packages.gotailwind
- python311Packages.gotailwind.dist
- python311Packages.huum
- python311Packages.huum.dist
- python311Packages.knocki
- python311Packages.knocki.dist
- python311Packages.mashumaro
- python311Packages.mashumaro.dist
- python311Packages.open-meteo
- python311Packages.open-meteo.dist
- python311Packages.pvo
- python311Packages.pvo.dist
- python311Packages.pydiscovergy
- python311Packages.pydiscovergy.dist
- python311Packages.pyrainbird
- python311Packages.pyrainbird.dist
- python311Packages.pysmlight
- python311Packages.pysmlight.dist
- python311Packages.radios
- python311Packages.radios.dist
- python311Packages.roombapy
- python311Packages.roombapy.dist
- python311Packages.sfrbox-api
- python311Packages.sfrbox-api.dist
- python311Packages.spotifyaio
- python311Packages.spotifyaio.dist
- python311Packages.tailscale
- python311Packages.tailscale.dist
- python311Packages.vehicle
- python311Packages.vehicle.dist
- python311Packages.wled
- python311Packages.wled.dist
- python312Packages.aioautomower
- python312Packages.aioautomower.dist
- python312Packages.aioelectricitymaps
- python312Packages.aioelectricitymaps.dist
- python312Packages.aiohasupervisor
- python312Packages.aiohasupervisor.dist
- python312Packages.aiojellyfin
- python312Packages.aiojellyfin.dist
- python312Packages.aiomealie
- python312Packages.aiomealie.dist
- python312Packages.aionotion
- python312Packages.aionotion.dist
- python312Packages.aioopenexchangerates
- python312Packages.aioopenexchangerates.dist
- python312Packages.aiortm
- python312Packages.aiortm.dist
- python312Packages.aiorussound
- python312Packages.aiorussound.dist
- python312Packages.aiostreammagic
- python312Packages.aiostreammagic.dist
- python312Packages.aiotankerkoenig
- python312Packages.aiotankerkoenig.dist
- python312Packages.airgradient
- python312Packages.airgradient.dist
- python312Packages.asyncarve
- python312Packages.asyncarve.dist
- python312Packages.autarco
- python312Packages.autarco.dist
- python312Packages.dbt-adapters
- python312Packages.dbt-adapters.dist
- python312Packages.dbt-bigquery
- python312Packages.dbt-bigquery.dist
- python312Packages.dbt-common
- python312Packages.dbt-common.dist
- python312Packages.dbt-postgres
- python312Packages.dbt-postgres.dist
- python312Packages.dbt-redshift
- python312Packages.dbt-redshift.dist
- python312Packages.dbt-snowflake
- python312Packages.dbt-snowflake.dist
- python312Packages.elgato
- python312Packages.elgato.dist
- python312Packages.fyta-cli
- python312Packages.fyta-cli.dist
- python312Packages.google-nest-sdm
- python312Packages.google-nest-sdm.dist
- python312Packages.google-photos-library-api
- python312Packages.google-photos-library-api.dist
- python312Packages.gotailwind
- python312Packages.gotailwind.dist
- python312Packages.huum
- python312Packages.huum.dist
- python312Packages.knocki
- python312Packages.knocki.dist
- python312Packages.mashumaro
- python312Packages.mashumaro.dist
- python312Packages.open-meteo
- python312Packages.open-meteo.dist
- python312Packages.pvo
- python312Packages.pvo.dist
- python312Packages.pydiscovergy
- python312Packages.pydiscovergy.dist
- python312Packages.pyrainbird
- python312Packages.pyrainbird.dist
- python312Packages.pysmlight
- python312Packages.pysmlight.dist
- python312Packages.python-bsblan
- python312Packages.python-bsblan.dist
- python312Packages.radios
- python312Packages.radios.dist
- python312Packages.roombapy
- python312Packages.roombapy.dist
- python312Packages.sfrbox-api
- python312Packages.sfrbox-api.dist
- python312Packages.solarlog-cli
- python312Packages.solarlog-cli.dist
- python312Packages.spotifyaio
- python312Packages.spotifyaio.dist
- python312Packages.tailscale
- python312Packages.tailscale.dist
- python312Packages.vehicle
- python312Packages.vehicle.dist
- python312Packages.wled
- python312Packages.wled.dist
