From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] swig1, swig2: remove
Date: Mon, 26 Aug 2024 08:26:15 +0000
Message-ID: <336845.c2309641320@nixpkgs.nixlore.dev>
In-Reply-To: <336845@nixpkgs.nixlore.dev>
References: <336845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336845#issuecomment-2309641320
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 336845` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- netbox_3_6
- python311Packages.subunit2sql
- python311Packages.subunit2sql.dist
- syncall
- syncall.dist

  6 packages failed to build:

- devpi-client
- devpi-client.dist
- python311Packages.jenkins-job-builder
- python311Packages.jenkins-job-builder.dist
- python312Packages.soapysdr
- python312Packages.soapysdr-with-plugins

  187 packages built:

- alot
- alot.dist
- barbicanclient (python311Packages.python-barbicanclient)
- barbicanclient.dist (python311Packages.python-barbicanclient.dist)
- breezy (python312Packages.breezy)
- breezy.dist (python312Packages.breezy.dist)
- cabal2nix
- caerbannog
- calendar-cli
- calendar-cli.dist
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
- glanceclient (python311Packages.python-glanceclient)
- glanceclient.dist (python311Packages.python-glanceclient.dist)
- gnome-keysign
- gnome-keysign.dist
- gtg
- haskellPackages.cabal2nix-unstable
- heatclient (python311Packages.python-heatclient)
- heatclient.dist (python311Packages.python-heatclient.dist)
- home-assistant-component-tests.caldav
- hydra_unstable
- ironicclient (python311Packages.python-ironicclient)
- ironicclient.dist (python311Packages.python-ironicclient.dist)
- klaus (python312Packages.klaus)
- klaus.dist (python312Packages.klaus.dist)
- kolla
- kolla.dist
- luarocks-packages-updater
- manilaclient (python311Packages.python-manilaclient)
- manilaclient.dist (python311Packages.python-manilaclient.dist)
- netbox (netbox_3_7)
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
- python311Packages.babeltrace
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
- python311Packages.gpgme
- python311Packages.gpgme.dev
- python311Packages.gpgme.info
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
- python311Packages.lttng
- python311Packages.multiscale-spatial-image
- python311Packages.multiscale-spatial-image.dist
- python311Packages.netbox-reorder-rack
- python311Packages.netbox-reorder-rack.dist
- python311Packages.openstackdocstheme
- python311Packages.openstackdocstheme.dist
- python311Packages.openstacksdk
- python311Packages.openstacksdk.dist
- python311Packages.openstacksdk.man
- python311Packages.osc-lib
- python311Packages.osc-lib.dist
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
- python311Packages.python-cinderclient
- python311Packages.python-cinderclient.dist
- python311Packages.python-designateclient
- python311Packages.python-designateclient.dist
- python311Packages.python-jenkins
- python311Packages.python-jenkins.dist
- python311Packages.python-keystoneclient
- python311Packages.python-keystoneclient.dist
- python311Packages.python-novaclient
- python311Packages.python-novaclient.dist
- swiftclient (python311Packages.python-swiftclient)
- swiftclient.dist (python311Packages.python-swiftclient.dist)
- python311Packages.scmrepo
- python311Packages.scmrepo.dist
- python311Packages.simplekv
- python311Packages.simplekv.dist
- python311Packages.soapysdr
- python311Packages.soapysdr-with-plugins
- python311Packages.stestr
- python311Packages.stestr.dist
- python311Packages.tempest
- python311Packages.tempest.dist
- python311Packages.xarray-datatree
- python311Packages.xarray-datatree.dist
- python312Packages.babeltrace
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
- python312Packages.gpgme
- python312Packages.gpgme.dev
- python312Packages.gpgme.info
- python312Packages.gto
- python312Packages.gto.dist
- python312Packages.hg-git
- python312Packages.hg-git.dist
- python312Packages.lttng
- python312Packages.multiscale-spatial-image
- python312Packages.multiscale-spatial-image.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.scmrepo
- python312Packages.scmrepo.dist
- python312Packages.simplekv
- python312Packages.simplekv.dist
- python312Packages.xarray-datatree
- python312Packages.xarray-datatree.dist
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
- zeyple
