From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.geventhttpclient: 2.3.1 -> 2.3.3
Date: Sun, 19 Jan 2025 16:32:44 +0000
Message-ID: <370939.c2600933566@nixpkgs.nixlore.dev>
In-Reply-To: <370939@nixpkgs.nixlore.dev>
References: <370939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370939#issuecomment-2600933566
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 370939`

---
### `x86_64-linux`

  :fast_forward: 10 packages marked as broken and skipped:

- netbox_3_7
- netbox_4_0
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poetry-plugin-up.dist
- python312Packages.dvc-gdrive
- python312Packages.dvc-gdrive.dist
- python312Packages.subunit2sql
- python312Packages.subunit2sql.dist
- syncall
- syncall.dist

  :x: 8 packages failed to build:

- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-audit-plugin.dist
- python313Packages.breezy
- python313Packages.breezy.dist
- python313Packages.check-manifest
- python313Packages.check-manifest.dist
- python313Packages.locust
- python313Packages.locust.dist

  :white_check_mark: 223 packages built:

- barbicanclient (python312Packages.python-barbicanclient)
- barbicanclient.dist (python312Packages.python-barbicanclient.dist)
- bashate
- bashate.dist
- breezy (python312Packages.breezy)
- breezy.dist (python312Packages.breezy.dist)
- cabal2nix
- calendar-cli
- calendar-cli.dist
- devpi-client
- devpi-client.dist
- dvc (python312Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python312Packages.dvc.dist)
- errands
- errbot
- errbot.dist
- flatpak-builder
- flatpak-builder.doc
- flatpak-builder.installedTests
- flatpak-builder.man
- gaphor
- gaphor.dist
- glanceclient (python312Packages.python-glanceclient)
- glanceclient.dist (python312Packages.python-glanceclient.dist)
- gtg
- haskellPackages.cabal2nix-unstable
- heatclient (python312Packages.python-heatclient)
- heatclient.dist (python312Packages.python-heatclient.dist)
- home-assistant-component-tests.caldav
- html5validator
- html5validator.dist
- hydra
- hydra.doc
- ironicclient (python312Packages.python-ironicclient)
- ironicclient.dist (python312Packages.python-ironicclient.dist)
- jenkins-job-builder (python312Packages.jenkins-job-builder)
- jenkins-job-builder.dist (python312Packages.jenkins-job-builder.dist)
- klaus (python312Packages.klaus)
- klaus.dist (python312Packages.klaus.dist)
- kolla
- kolla.dist
- luarocks-packages-updater
- luarocks-packages-updater.dist
- magnumclient (python312Packages.python-magnumclient)
- magnumclient.dist (python312Packages.python-magnumclient.dist)
- manilaclient (python312Packages.python-manilaclient)
- manilaclient.dist (python312Packages.python-manilaclient.dist)
- mistralclient (python312Packages.python-mistralclient)
- mistralclient.dist (python312Packages.python-mistralclient.dist)
- netbox (netbox_4_1)
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- nix-update-source.dist
- openstackclient (python312Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python312Packages.python-openstackclient.dist)
- poetry
- poetry.dist
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-export.dist
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-shell.dist
- python312Packages.caldav
- python312Packages.caldav.dist
- python312Packages.check-manifest
- python312Packages.check-manifest.dist
- python312Packages.cliff
- python312Packages.cliff.dist
- python312Packages.debtcollector
- python312Packages.debtcollector.dist
- python312Packages.dulwich
- python312Packages.dulwich.dist
- python312Packages.dvc-hdfs
- python312Packages.dvc-hdfs.dist
- python312Packages.dvc-studio-client
- python312Packages.dvc-studio-client.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.geventhttpclient
- python312Packages.geventhttpclient.dist
- python312Packages.gto
- python312Packages.gto.dist
- python312Packages.hacking
- python312Packages.hacking.dist
- python312Packages.hg-git
- python312Packages.hg-git.dist
- python312Packages.keystoneauth1
- python312Packages.keystoneauth1.dist
- python312Packages.locust
- python312Packages.locust.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-floorplan-plugin
- python312Packages.netbox-floorplan-plugin.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-napalm-plugin
- python312Packages.netbox-napalm-plugin.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-topology-views
- python312Packages.netbox-topology-views.dist
- python312Packages.openstackdocstheme
- python312Packages.openstackdocstheme.dist
- python312Packages.openstacksdk
- python312Packages.openstacksdk.dist
- python312Packages.openstacksdk.man
- python312Packages.os-client-config
- python312Packages.os-client-config.dist
- python312Packages.osc-lib
- python312Packages.osc-lib.dist
- python312Packages.osc-placement
- python312Packages.osc-placement.dist
- python312Packages.oslo-concurrency
- python312Packages.oslo-concurrency.dist
- python312Packages.oslo-config
- python312Packages.oslo-config.dist
- python312Packages.oslo-context
- python312Packages.oslo-context.dist
- python312Packages.oslo-db
- python312Packages.oslo-db.dist
- python312Packages.oslo-i18n
- python312Packages.oslo-i18n.dist
- python312Packages.oslo-log
- python312Packages.oslo-log.dist
- python312Packages.oslo-serialization
- python312Packages.oslo-serialization.dist
- python312Packages.oslo-utils
- python312Packages.oslo-utils.dist
- python312Packages.osprofiler
- python312Packages.osprofiler.dist
- python312Packages.pygerber
- python312Packages.pygerber.dist
- python312Packages.python-aodhclient
- python312Packages.python-aodhclient.dist
- python312Packages.python-cinderclient
- python312Packages.python-cinderclient.dist
- python312Packages.python-designateclient
- python312Packages.python-designateclient.dist
- python312Packages.python-jenkins
- python312Packages.python-jenkins.dist
- python312Packages.python-keystoneclient
- python312Packages.python-keystoneclient.dist
- python312Packages.python-neutronclient
- python312Packages.python-neutronclient.dist
- python312Packages.python-novaclient
- python312Packages.python-novaclient.dist
- python312Packages.python-octaviaclient
- python312Packages.python-octaviaclient.dist
- swiftclient (python312Packages.python-swiftclient)
- swiftclient.dist (python312Packages.python-swiftclient.dist)
- troveclient (python312Packages.python-troveclient)
- troveclient.dist (python312Packages.python-troveclient.dist)
- watcherclient (python312Packages.python-watcherclient)
- watcherclient.dist (python312Packages.python-watcherclient.dist)
- python312Packages.python-zaqarclient
- python312Packages.python-zaqarclient.dist
- zunclient (python312Packages.python-zunclient)
- zunclient.dist (python312Packages.python-zunclient.dist)
- python312Packages.scmrepo
- python312Packages.scmrepo.dist
- python312Packages.simplekv
- python312Packages.simplekv.dist
- python312Packages.stestr
- python312Packages.stestr.dist
- python312Packages.tempest
- python312Packages.tempest.dist
- python313Packages.caldav
- python313Packages.caldav.dist
- python313Packages.dulwich
- python313Packages.dulwich.dist
- python313Packages.dvc-studio-client
- python313Packages.dvc-studio-client.dist
- python313Packages.geventhttpclient
- python313Packages.geventhttpclient.dist
- python313Packages.gto
- python313Packages.gto.dist
- python313Packages.hg-git
- python313Packages.hg-git.dist
- python313Packages.klaus
- python313Packages.klaus.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.pygerber
- python313Packages.pygerber.dist
- python313Packages.scmrepo
- python313Packages.scmrepo.dist
- python313Packages.simplekv
- python313Packages.simplekv.dist
- reno
- reno.dist
- sherlock
- sherlock.dist
- silver-platter
- silver-platter.dist
- vcstool
- vcstool.dist
- xandikos
- xandikos.dist
