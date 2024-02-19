From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.ibis-framework: 7.1.0 -> 8.0.0
Date: Mon, 19 Feb 2024 01:02:55 +0000
Message-ID: <288207.r1887394518@nixpkgs.nixlore.dev>
In-Reply-To: <288207@nixpkgs.nixlore.dev>
References: <288207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288207#pullrequestreview-1887394518
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

errors building originated with the python packages which are listed as broken in https://malob.github.io/nix-review-tools-reports/nixpkgs:trunk/nixpkgs_trunk_1804408.html
- consonance
- tf2onnx

Result of `nixpkgs-review pr 288207` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages marked as broken and skipped:

- apache-airflow
- apache-airflow.dist
- home-assistant-component-tests.roomba
- home-assistant-component-tests.snooz
- home-assistant-component-tests.sonos
- home-assistant-component-tests.volvooncall
- python312Packages.junos-eznc
- python312Packages.junos-eznc.dist
- python312Packages.pysnooz
- python312Packages.pysnooz.dist
- python312Packages.soco
- python312Packages.soco.dist
- python312Packages.streamz
- python312Packages.streamz.dist
- python312Packages.volvooncall
- python312Packages.volvooncall.dist

  6 packages failed to build:

- python311Packages.tf2onnx
- python311Packages.tf2onnx.dist
- python312Packages.consonance
- python312Packages.consonance.dist
- python312Packages.yowsup
- python312Packages.yowsup.dist

  94 packages built:

- apkleaks
- apkleaks.dist
- beets (beetsPackages.beets ,beetsPackages.beets-stable)
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beets.dist (beetsPackages.beets-stable.dist ,beetsPackages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc ,beetsPackages.beets.doc)
- beets.man (beetsPackages.beets-stable.man ,beetsPackages.beets.man)
- jadx
- mkchromecast
- mkchromecast.dist
- napalm
- napalm.dist
- nbutools
- nbutools.dist
- peering-manager
- python311Packages.amqtt
- python311Packages.amqtt.dist
- python311Packages.bambi
- python311Packages.bambi.dist
- python311Packages.catboost
- python311Packages.catboost.dist
- python311Packages.consonance
- python311Packages.consonance.dist
- python311Packages.diagrams
- python311Packages.diagrams.dist
- python311Packages.dissononce
- python311Packages.dissononce.dist
- python311Packages.graphviz
- python311Packages.graphviz.dist
- python311Packages.ibis-framework
- python311Packages.ibis-framework.dist
- python311Packages.insightface
- python311Packages.insightface.dist
- python311Packages.junos-eznc
- python311Packages.junos-eznc.dist
- python311Packages.mxnet
- python311Packages.mxnet.dist
- python311Packages.napalm
- python311Packages.napalm-hp-procurve
- python311Packages.napalm-hp-procurve.dist
- python311Packages.napalm.dist
- python311Packages.pipdeptree
- python311Packages.pipdeptree.dist
- python311Packages.pyhepmc
- python311Packages.pyhepmc.dist
- python311Packages.pysnooz
- python311Packages.pysnooz.dist
- python311Packages.pytm
- python311Packages.pytm.dist
- python311Packages.roombapy
- python311Packages.roombapy.dist
- python311Packages.skidl
- python311Packages.skidl.dist
- python311Packages.soco
- python311Packages.soco.dist
- python311Packages.streamz
- python311Packages.streamz.dist
- python311Packages.transitions
- python311Packages.transitions.dist
- python311Packages.volvooncall
- python311Packages.volvooncall.dist
- python311Packages.yowsup
- python311Packages.yowsup.dist
- python312Packages.amqtt
- python312Packages.amqtt.dist
- python312Packages.diagrams
- python312Packages.diagrams.dist
- python312Packages.dissononce
- python312Packages.dissononce.dist
- python312Packages.graphviz
- python312Packages.graphviz.dist
- python312Packages.mxnet
- python312Packages.mxnet.dist
- python312Packages.pyhepmc
- python312Packages.pyhepmc.dist
- python312Packages.roombapy
- python312Packages.roombapy.dist
- python312Packages.transitions
- python312Packages.transitions.dist
- quark-engine
- quark-engine.dist
- quodlibet-full
- quodlibet-full.dist
- quodlibet-full.doc
- quodlibet-xine-full
- quodlibet-xine-full.dist
- quodlibet-xine-full.doc
- sbomnix
- sbomnix.dist
- soco-cli
- soco-cli.dist

---

errors building originated with the python packages which are listed as broken in https://malob.github.io/nix-review-tools-reports/nixpkgs:trunk/nixpkgs_trunk_1804408.html
- scikit-learn
- pyhepmc
- axolotl-curve25519
- transitions (not broken on hydra but flakey build, got tests to pass after a couple tries)

Result of `nixpkgs-review pr 288207` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  38 packages marked as broken and skipped:

- apache-airflow
- apache-airflow.dist
- napalm
- napalm.dist
- python311Packages.napalm
- python311Packages.napalm-hp-procurve
- python311Packages.napalm-hp-procurve.dist
- python311Packages.napalm.dist
- python311Packages.pysnooz
- python311Packages.pysnooz.dist
- python311Packages.streamz
- python311Packages.streamz.dist
- python311Packages.tf2onnx
- python311Packages.tf2onnx.dist
- python312Packages.catboost
- python312Packages.catboost.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.junos-eznc
- python312Packages.junos-eznc.dist
- python312Packages.pysnooz
- python312Packages.pysnooz.dist
- python312Packages.pytm
- python312Packages.pytm.dist
- python312Packages.soco
- python312Packages.soco.dist
- python312Packages.streamz
- python312Packages.streamz.dist
- python312Packages.tf2onnx
- python312Packages.tf2onnx.dist
- python312Packages.volvooncall
- python312Packages.volvooncall.dist
- quodlibet-full
- quodlibet-full.dist
- quodlibet-full.doc
- quodlibet-xine-full
- quodlibet-xine-full.dist
- quodlibet-xine-full.doc

  34 packages failed to build:

- python311Packages.amqtt
- python311Packages.amqtt.dist
- python311Packages.consonance
- python311Packages.consonance.dist
- python311Packages.dissononce
- python311Packages.dissononce.dist
- python311Packages.insightface
- python311Packages.insightface.dist
- python311Packages.junos-eznc
- python311Packages.junos-eznc.dist
- python311Packages.pyhepmc
- python311Packages.pyhepmc.dist
- python311Packages.roombapy
- python311Packages.roombapy.dist
- python311Packages.transitions
- python311Packages.transitions.dist
- python311Packages.volvooncall
- python311Packages.volvooncall.dist
- python311Packages.yowsup
- python311Packages.yowsup.dist
- python312Packages.amqtt
- python312Packages.amqtt.dist
- python312Packages.consonance
- python312Packages.consonance.dist
- python312Packages.dissononce
- python312Packages.dissononce.dist
- python312Packages.pyhepmc
- python312Packages.pyhepmc.dist
- python312Packages.roombapy
- python312Packages.roombapy.dist
- python312Packages.transitions
- python312Packages.transitions.dist
- python312Packages.yowsup
- python312Packages.yowsup.dist

  39 packages built:

- apkleaks
- apkleaks.dist
- jadx
- mkchromecast
- mkchromecast.dist
- nbutools
- nbutools.dist
- python311Packages.catboost
- python311Packages.catboost.dist
- python311Packages.diagrams
- python311Packages.diagrams.dist
- python311Packages.graphviz
- python311Packages.graphviz.dist
- python311Packages.ibis-framework
- python311Packages.ibis-framework.dist
- python311Packages.mxnet
- python311Packages.mxnet.dist
- python311Packages.pipdeptree
- python311Packages.pipdeptree.dist
- python311Packages.pytm
- python311Packages.pytm.dist
- python311Packages.skidl
- python311Packages.skidl.dist
- python311Packages.soco
- python311Packages.soco.dist
- python312Packages.diagrams
- python312Packages.diagrams.dist
- python312Packages.graphviz
- python312Packages.graphviz.dist
- python312Packages.mxnet
- python312Packages.mxnet.dist
- python312Packages.skidl
- python312Packages.skidl.dist
- quark-engine
- quark-engine.dist
- sbomnix
- sbomnix.dist
- soco-cli
- soco-cli.dist

Reviewed-by: ghost <ghost@users.noreply.github.com>
