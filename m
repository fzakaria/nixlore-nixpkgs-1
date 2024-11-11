From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dulwich: 0.22.1 -> 0.22.5
Date: Mon, 11 Nov 2024 22:38:38 +0000
Message-ID: <355275.c2469205882@nixpkgs.nixlore.dev>
In-Reply-To: <355275@nixpkgs.nixlore.dev>
References: <355275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355275#issuecomment-2469205882
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 355275`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python311Packages.subunit2sql
- python311Packages.subunit2sql.dist
- syncall
- syncall.dist

  :x: 4 packages failed to build:

- openllm
- openllm.dist
- python311Packages.jenkins-job-builder
- python311Packages.jenkins-job-builder.dist

  :white_check_mark: 209 packages built:

- barbicanclient (python311Packages.python-barbicanclient)
- barbicanclient.dist (python311Packages.python-barbicanclient.dist)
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
- glanceclient (python311Packages.python-glanceclient)
- glanceclient.dist (python311Packages.python-glanceclient.dist)
- gtg
- heatclient (python311Packages.python-heatclient)
- heatclient.dist (python311Packages.python-heatclient.dist)
- home-assistant-component-tests.caldav
- hydra
- ironicclient (python311Packages.python-ironicclient)
- ironicclient.dist (python311Packages.python-ironicclient.dist)
- klaus (python312Packages.klaus)
- klaus.dist (python312Packages.klaus.dist)
- kolla
- kolla.dist
- luarocks-packages-updater
- luarocks-packages-updater.dist
- magnumclient (python311Packages.python-magnumclient)
- magnumclient.dist (python311Packages.python-magnumclient.dist)
- manilaclient (python311Packages.python-manilaclient)
- manilaclient.dist (python311Packages.python-manilaclient.dist)
- mistralclient (python311Packages.python-mistralclient)
- mistralclient.dist (python311Packages.python-mistralclient.dist)
- netbox
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- nix-update-source.dist
- openstackclient (python311Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python311Packages.python-openstackclient.dist)
- poetry
- poetry.dist
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-audit-plugin.dist
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poetry-plugin-up.dist
- python311Packages.breezy
- python311Packages.breezy.dist
- python311Packages.caldav
- python311Packages.caldav.dist
- python311Packages.check-manifest
- python311Packages.check-manifest.dist
- python311Packages.cliff
- python311Packages.cliff.dist
- python311Packages.debtcollector
- python311Packages.debtcollector.dist
- python311Packages.dulwich
- python311Packages.dulwich.dist
- python311Packages.dvc
- python311Packages.dvc-gdrive
- python311Packages.dvc-gdrive.dist
- python311Packages.dvc-hdfs
- python311Packages.dvc-hdfs.dist
- python311Packages.dvc-studio-client
- python311Packages.dvc-studio-client.dist
- python311Packages.dvc.dist
- python311Packages.dvclive
- python311Packages.dvclive.dist
- python311Packages.gto
- python311Packages.gto.dist
- python311Packages.hacking
- python311Packages.hacking.dist
- python311Packages.hg-git
- python311Packages.hg-git.dist
- python311Packages.keystoneauth1
- python311Packages.keystoneauth1.dist
- python311Packages.klaus
- python311Packages.klaus.dist
- python311Packages.mmcv
- python311Packages.mmcv.dist
- python311Packages.mmengine
- python311Packages.mmengine.dist
- python311Packages.netbox-bgp
- python311Packages.netbox-bgp.dist
- python311Packages.netbox-documents
- python311Packages.netbox-documents.dist
- python311Packages.netbox-reorder-rack
- python311Packages.netbox-reorder-rack.dist
- python311Packages.openstackdocstheme
- python311Packages.openstackdocstheme.dist
- python311Packages.openstacksdk
- python311Packages.openstacksdk.dist
- python311Packages.openstacksdk.man
- python311Packages.os-client-config
- python311Packages.os-client-config.dist
- python311Packages.osc-lib
- python311Packages.osc-lib.dist
- python311Packages.osc-placement
- python311Packages.osc-placement.dist
- python311Packages.oslo-concurrency
- python311Packages.oslo-concurrency.dist
- python311Packages.oslo-config
- python311Packages.oslo-config.dist
- python311Packages.oslo-context
- python311Packages.oslo-context.dist
- python311Packages.oslo-db
- python311Packages.oslo-db.dist
- python311Packages.oslo-i18n
- python311Packages.oslo-i18n.dist
- python311Packages.oslo-log
- python311Packages.oslo-log.dist
- python311Packages.oslo-serialization
- python311Packages.oslo-serialization.dist
- python311Packages.oslo-utils
- python311Packages.oslo-utils.dist
- python311Packages.osprofiler
- python311Packages.osprofiler.dist
- python311Packages.python-aodhclient
- python311Packages.python-aodhclient.dist
- python311Packages.python-cinderclient
- python311Packages.python-cinderclient.dist
- python311Packages.python-designateclient
- python311Packages.python-designateclient.dist
- python311Packages.python-jenkins
- python311Packages.python-jenkins.dist
- python311Packages.python-keystoneclient
- python311Packages.python-keystoneclient.dist
- python311Packages.python-neutronclient
- python311Packages.python-neutronclient.dist
- python311Packages.python-novaclient
- python311Packages.python-novaclient.dist
- python311Packages.python-octaviaclient
- python311Packages.python-octaviaclient.dist
- swiftclient (python311Packages.python-swiftclient)
- swiftclient.dist (python311Packages.python-swiftclient.dist)
- troveclient (python311Packages.python-troveclient)
- troveclient.dist (python311Packages.python-troveclient.dist)
- watcherclient (python311Packages.python-watcherclient)
- watcherclient.dist (python311Packages.python-watcherclient.dist)
- python311Packages.python-zaqarclient
- python311Packages.python-zaqarclient.dist
- zunclient (python311Packages.python-zunclient)
- zunclient.dist (python311Packages.python-zunclient.dist)
- python311Packages.scmrepo
- python311Packages.scmrepo.dist
- python311Packages.simplekv
- python311Packages.simplekv.dist
- python311Packages.stestr
- python311Packages.stestr.dist
- python311Packages.swift
- python311Packages.swift.dist
- python311Packages.tempest
- python311Packages.tempest.dist
- python312Packages.caldav
- python312Packages.caldav.dist
- python312Packages.check-manifest
- python312Packages.check-manifest.dist
- python312Packages.dulwich
- python312Packages.dulwich.dist
- python312Packages.dvc-gdrive
- python312Packages.dvc-gdrive.dist
- python312Packages.dvc-hdfs
- python312Packages.dvc-hdfs.dist
- python312Packages.dvc-studio-client
- python312Packages.dvc-studio-client.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.gto
- python312Packages.gto.dist
- python312Packages.hg-git
- python312Packages.hg-git.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.scmrepo
- python312Packages.scmrepo.dist
- python312Packages.simplekv
- python312Packages.simplekv.dist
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
