From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fittrackee: v0.9.3 -> v0.9.4
Date: Thu, 03 Apr 2025 13:34:36 +0000
Message-ID: <395755.c2775813358@nixpkgs.nixlore.dev>
In-Reply-To: <395755@nixpkgs.nixlore.dev>
References: <395755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395755#issuecomment-2775813358
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 395755`

---
### `x86_64-linux`

  :fast_forward: 18 packages marked as broken and skipped:

- opsdroid
- opsdroid.dist
- python312Packages.elegy
- python312Packages.elegy.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.treex
- python312Packages.treex.dist
- python313Packages.cassandra-driver
- python313Packages.cassandra-driver.dist
- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-objstorage
- python313Packages.swh-objstorage.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist

  :x: 32 packages failed to build:

- python312Packages.awswrangler
- python312Packages.awswrangler.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python313Packages.awswrangler
- python313Packages.awswrangler.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist
- sourcehut.buildsrht
- sourcehut.buildsrht.dist
- sourcehut.gitsrht
- sourcehut.gitsrht.dist
- sourcehut.hgsrht
- sourcehut.hgsrht.dist
- sourcehut.hubsrht
- sourcehut.hubsrht.dist
- sourcehut.listssrht
- sourcehut.listssrht.dist
- sourcehut.mansrht
- sourcehut.mansrht.dist
- sourcehut.metasrht
- sourcehut.metasrht.dist
- sourcehut.pastesrht
- sourcehut.pastesrht.dist
- sourcehut.todosrht
- sourcehut.todosrht.dist
- wapiti
- wapiti.dist

  :white_check_mark: 173 packages built:

- authentik
- cassandra (cassandra_4)
- cassandra_3_0
- cassandra_3_11
- charmcraft
- charmcraft.dist
- datalad (python312Packages.datalad)
- datalad-gooey (python312Packages.datalad-gooey)
- datalad-gooey.dist (python312Packages.datalad-gooey.dist)
- datalad.dist (python312Packages.datalad.dist)
- datatrove
- datatrove.dist
- devtoolbox
- fittrackee
- fittrackee.dist
- ghunt
- ghunt.dist
- gnome-feeds
- gnome-keysign
- gnome-keysign.dist
- klaus (python312Packages.klaus)
- klaus.dist (python312Packages.klaus.dist)
- magic-wormhole (python312Packages.magic-wormhole)
- magic-wormhole.dist (python312Packages.magic-wormhole.dist)
- marge-bot
- marge-bot.dist
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider.dist
- minari (python312Packages.minari)
- minari.dist (python312Packages.minari.dist)
- mktxp
- multiqc
- multiqc.dist
- paperless-ngx
- pg_activity
- pg_activity.dist
- prefect
- prefect.dist
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.cassandra-driver
- python312Packages.cassandra-driver.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python312Packages.delorean
- python312Packages.delorean.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.flower
- python312Packages.flower.dist
- python312Packages.flowjax
- python312Packages.flowjax.dist
- python312Packages.gehomesdk
- python312Packages.gehomesdk.dist
- python312Packages.gekitchen
- python312Packages.gekitchen.dist
- python312Packages.gremlinpython
- python312Packages.gremlinpython.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.humanize
- python312Packages.humanize.dist
- python312Packages.jinja2-humanize-extension
- python312Packages.jinja2-humanize-extension.dist
- python312Packages.karton-mwdb-reporter
- python312Packages.karton-mwdb-reporter.dist
- python312Packages.maya
- python312Packages.maya.dist
- python312Packages.mqtt2influxdb
- python312Packages.mqtt2influxdb.dist
- python312Packages.mwdblib
- python312Packages.mwdblib.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.orbax-checkpoint
- python312Packages.orbax-checkpoint.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.pins
- python312Packages.pins.dist
- python312Packages.pycron
- python312Packages.pycron.dist
- python312Packages.radish-bdd
- python312Packages.radish-bdd.dist
- python312Packages.secure
- python312Packages.secure.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.swh-export
- python312Packages.swh-export.dist
- python312Packages.swh-objstorage
- python312Packages.swh-objstorage.dist
- python312Packages.swh-scheduler
- python312Packages.swh-scheduler.dist
- python312Packages.swh-storage
- python312Packages.swh-storage.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.torchio
- python312Packages.torchio.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python312Packages.waymax
- python312Packages.waymax.dist
- python313Packages.datalad
- python313Packages.datalad-gooey
- python313Packages.datalad-gooey.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- python313Packages.datalad.dist
- python313Packages.delorean
- python313Packages.delorean.dist
- python313Packages.flower
- python313Packages.flower.dist
- python313Packages.gehomesdk
- python313Packages.gehomesdk.dist
- python313Packages.gekitchen
- python313Packages.gekitchen.dist
- python313Packages.gremlinpython
- python313Packages.gremlinpython.dist
- python313Packages.humanize
- python313Packages.humanize.dist
- python313Packages.jinja2-humanize-extension
- python313Packages.jinja2-humanize-extension.dist
- python313Packages.karton-mwdb-reporter
- python313Packages.karton-mwdb-reporter.dist
- python313Packages.klaus
- python313Packages.klaus.dist
- python313Packages.magic-wormhole
- python313Packages.magic-wormhole.dist
- python313Packages.maya
- python313Packages.maya.dist
- python313Packages.mqtt2influxdb
- python313Packages.mqtt2influxdb.dist
- python313Packages.mwdblib
- python313Packages.mwdblib.dist
- python313Packages.pins
- python313Packages.pins.dist
- python313Packages.pycron
- python313Packages.pycron.dist
- python313Packages.radish-bdd
- python313Packages.radish-bdd.dist
- python313Packages.secure
- python313Packages.secure.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- sourcehut.coresrht
- sourcehut.coresrht.dist
- swh
- tahoe-lafs
- tahoe-lafs.dist
- tahoe-lafs.doc
- tahoe-lafs.info
- terraform-compliance
- terraform-compliance.dist
- todoman
- todoman.dist
- twtxt
- twtxt.dist
