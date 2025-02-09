From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mimalloc: Fixes and portability improvements
Date: Sun, 09 Feb 2025 10:30:03 +0000
Message-ID: <380289.c2646166673@nixpkgs.nixlore.dev>
In-Reply-To: <380289@nixpkgs.nixlore.dev>
References: <380289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380289#issuecomment-2646166673
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 380289`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- hyprlandPlugins.hycov
- hyprlandPlugins.hyprfocus

  :x: 82 packages failed to build:

- ansible-later
- ansible-later.dist
- ansible_2_16
- ansible_2_16.dist
- dbt (python312Packages.dbt-core)
- dbt.dist (python312Packages.dbt-core.dist)
- harlequin
- harlequin.dist
- kazumi
- kazumi.debug
- kazumi.pubcache
- marimo (python312Packages.marimo)
- marimo.dist (python312Packages.marimo.dist)
- oneanime
- oneanime.debug
- oneanime.pubcache
- open-webui
- open-webui.dist
- private-gpt
- private-gpt.dist
- python312Packages.altair
- python312Packages.altair.dist
- python312Packages.dbt-bigquery
- python312Packages.dbt-bigquery.dist
- python312Packages.dbt-postgres
- python312Packages.dbt-postgres.dist
- python312Packages.dbt-redshift
- python312Packages.dbt-redshift.dist
- python312Packages.dbt-snowflake
- python312Packages.dbt-snowflake.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.great-expectations
- python312Packages.great-expectations.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.narwhals
- python312Packages.narwhals.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.qcodes-contrib-drivers
- python312Packages.qcodes-contrib-drivers.dist
- python312Packages.skops
- python312Packages.skops.dist
- streamlit (python312Packages.streamlit)
- streamlit.dist (python312Packages.streamlit.dist)
- python312Packages.textual-fastdatatable
- python312Packages.textual-fastdatatable.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.vega
- python312Packages.vega.dist
- python313Packages.altair
- python313Packages.altair.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.great-expectations
- python313Packages.great-expectations.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.marimo
- python313Packages.marimo.dist
- python313Packages.narwhals
- python313Packages.narwhals.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.qcodes-contrib-drivers
- python313Packages.qcodes-contrib-drivers.dist
- python313Packages.skops
- python313Packages.skops.dist
- python313Packages.streamlit
- python313Packages.streamlit.dist
- python313Packages.textual-fastdatatable
- python313Packages.textual-fastdatatable.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.vega
- python313Packages.vega.dist
- python313Packages.weaviate-client
- python313Packages.weaviate-client.dist

  :white_check_mark: 171 packages built:

- ansible (python312Packages.ansible-core)
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (python312Packages.ansible-core.dist)
- appdaemon
- appdaemon.dist
- art
- dash-mpd-cli
- deepdiff (python312Packages.deepdiff)
- deepdiff.dist (python312Packages.deepdiff.dist)
- flet-client-flutter
- flet-client-flutter.debug
- flet-client-flutter.pubcache
- grimblast
- hdrop
- home-assistant-component-tests.apple_tv
- home-assistant-component-tests.litterrobot
- hyperspeedcube
- hyprland
- hyprland.dev
- hyprland.man
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprexpo
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprscroller
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtrails
- hyprlandPlugins.hyprwinwrap
- hyprshade
- hyprshade.dist
- hyprshot
- immich-machine-learning
- immich-machine-learning.dist
- mimalloc
- mimalloc.dev
- mold
- mold-wrapped
- molecule (python312Packages.molecule)
- molecule.dist (python312Packages.molecule.dist)
- napalm
- napalm.dist
- nwg-panel
- nwg-panel.dist
- openscad-unstable
- peering-manager
- poetry
- poetry.dist
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-audit-plugin.dist
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-export.dist
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-shell.dist
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poetry-plugin-up.dist
- python312Packages.albumentations
- python312Packages.albumentations.dist
- python312Packages.ansible
- python312Packages.ansible-compat
- python312Packages.ansible-compat.dist
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.ansible-runner
- python312Packages.ansible-runner.dist
- python312Packages.ansible-vault-rw
- python312Packages.ansible-vault-rw.dist
- python312Packages.ansible.dist
- python312Packages.atsim-potentials
- python312Packages.atsim-potentials.dist
- python312Packages.dbt-adapters
- python312Packages.dbt-adapters.dist
- python312Packages.dbt-common
- python312Packages.dbt-common.dist
- python312Packages.dipy
- python312Packages.dipy.dist
- python312Packages.fastexcel
- python312Packages.fastexcel.dist
- python312Packages.flet-cli
- python312Packages.flet-cli.dist
- python312Packages.flet-desktop
- python312Packages.flet-desktop.dist
- python312Packages.flet-web
- python312Packages.flet-web.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.jupysql
- python312Packages.jupysql.dist
- python312Packages.lancedb
- python312Packages.lancedb.dist
- python312Packages.napalm
- python312Packages.napalm-hp-procurve
- python312Packages.napalm-hp-procurve.dist
- python312Packages.napalm-ros
- python312Packages.napalm-ros.dist
- python312Packages.napalm.dist
- python312Packages.netbox-napalm-plugin
- python312Packages.netbox-napalm-plugin.dist
- python312Packages.polars
- python312Packages.polars.dist
- python312Packages.pyatv
- python312Packages.pyatv.dist
- python312Packages.pylance
- python312Packages.pylance.dist
- python312Packages.pylitterbot
- python312Packages.pylitterbot.dist
- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- python312Packages.qcodes
- python312Packages.qcodes.dist
- python312Packages.trx-python
- python312Packages.trx-python.dist
- ttp (python312Packages.ttp)
- ttp.dist (python312Packages.ttp.dist)
- python312Packages.unstructured
- python312Packages.unstructured.dist
- python312Packages.weaviate-client
- python312Packages.weaviate-client.dist
- python313Packages.albumentations
- python313Packages.albumentations.dist
- python313Packages.deepdiff
- python313Packages.deepdiff.dist
- python313Packages.dipy
- python313Packages.dipy.dist
- python313Packages.fastexcel
- python313Packages.fastexcel.dist
- python313Packages.flet-cli
- python313Packages.flet-cli.dist
- python313Packages.flet-desktop
- python313Packages.flet-desktop.dist
- python313Packages.flet-web
- python313Packages.flet-web.dist
- python313Packages.insightface
- python313Packages.insightface.dist
- python313Packages.jupysql
- python313Packages.jupysql.dist
- python313Packages.lancedb
- python313Packages.lancedb.dist
- python313Packages.polars
- python313Packages.polars.dist
- python313Packages.pyatv
- python313Packages.pyatv.dist
- python313Packages.pylance
- python313Packages.pylance.dist
- python313Packages.pylitterbot
- python313Packages.pylitterbot.dist
- python313Packages.qcodes
- python313Packages.qcodes.dist
- python313Packages.trx-python
- python313Packages.trx-python.dist
- python313Packages.unstructured
- python313Packages.unstructured.dist
- scap-security-guide
- shaka-packager
- sherlock
- sherlock.dist
- sublime-music
- sublime-music.dist
- sv-lang
- universal-android-debloater
- unstructured-api
- waybar
- xdg-desktop-portal-hyprland
