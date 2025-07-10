From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dulwich: re-enable darwin tests
Date: Thu, 10 Jul 2025 08:06:53 +0000
Message-ID: <423572.c3056217744@nixpkgs.nixlore.dev>
In-Reply-To: <423572@nixpkgs.nixlore.dev>
References: <423572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423572#issuecomment-3056217744
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423572`
Commit: `c3d1a598fe375b66eb69e5fdbbd4bfd206f1f249`

---
### `x86_64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_1
- netbox_4_2

  :x: 77 packages failed to build:

- calendar-cli
- calendar-cli.dist
- errands
- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- python312Packages.caldav
- python312Packages.caldav.dist
- python312Packages.osc-lib
- python312Packages.osc-lib.dist
- python312Packages.osc-placement
- python312Packages.osc-placement.dist
- python312Packages.pygerber
- python312Packages.pygerber.dist
- python312Packages.python-aodhclient
- python312Packages.python-aodhclient.dist
- python312Packages.python-designateclient
- python312Packages.python-designateclient.dist
- python312Packages.python-heatclient
- python312Packages.python-heatclient.dist
- python312Packages.python-ironicclient
- python312Packages.python-ironicclient.dist
- python312Packages.python-magnumclient
- python312Packages.python-magnumclient.dist
- python312Packages.python-manilaclient
- python312Packages.python-manilaclient.dist
- python312Packages.python-mistralclient
- python312Packages.python-mistralclient.dist
- python312Packages.python-neutronclient
- python312Packages.python-neutronclient.dist
- python312Packages.python-octaviaclient
- python312Packages.python-octaviaclient.dist
- python312Packages.python-openstackclient
- python312Packages.python-openstackclient.dist
- python312Packages.python-troveclient
- python312Packages.python-troveclient.dist
- python312Packages.python-watcherclient
- python312Packages.python-watcherclient.dist
- python312Packages.python-zaqarclient
- python312Packages.python-zaqarclient.dist
- python312Packages.python-zunclient
- python312Packages.python-zunclient.dist
- python313Packages.caldav
- python313Packages.caldav.dist
- python313Packages.osc-lib
- python313Packages.osc-lib.dist
- python313Packages.osc-placement
- python313Packages.osc-placement.dist
- python313Packages.pygerber
- python313Packages.pygerber.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- python313Packages.python-designateclient
- python313Packages.python-designateclient.dist
- python313Packages.python-neutronclient
- python313Packages.python-neutronclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- watcherclient (python313Packages.python-watcherclient)
- watcherclient.dist (python313Packages.python-watcherclient.dist)
- python313Packages.python-zaqarclient
- python313Packages.python-zaqarclient.dist
- zunclient (python313Packages.python-zunclient)
- zunclient.dist (python313Packages.python-zunclient.dist)

  :white_check_mark: 227 packages built:

- barbicanclient (python313Packages.python-barbicanclient)
- barbicanclient.dist (python313Packages.python-barbicanclient.dist)
- bashate
- bashate.dist
- breezy (python313Packages.breezy)
- breezy.dist (python313Packages.breezy.dist)
- cabal2nix
- devpi-client
- devpi-client.dist
- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- git-dumper
- git-dumper.dist
- glanceclient (python313Packages.python-glanceclient)
- glanceclient.dist (python313Packages.python-glanceclient.dist)
- haskellPackages.cabal2nix-unstable
- html5validator
- html5validator.dist
- jenkins-job-builder (python313Packages.jenkins-job-builder)
- jenkins-job-builder.dist (python313Packages.jenkins-job-builder.dist)
- klaus (python313Packages.klaus)
- klaus.dist (python313Packages.klaus.dist)
- kolla
- kolla.dist
- luarocks-packages-updater
- luarocks-packages-updater.dist
- netbox (netbox_4_3)
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- nix-update-source.dist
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
- python312Packages.breezy
- python312Packages.breezy.dist
- python312Packages.check-manifest
- python312Packages.check-manifest.dist
- python312Packages.cliff
- python312Packages.cliff.dist
- python312Packages.debtcollector
- python312Packages.debtcollector.dist
- python312Packages.dulwich
- python312Packages.dulwich.dist
- python312Packages.dvc
- python312Packages.dvc-hdfs
- python312Packages.dvc-hdfs.dist
- python312Packages.dvc-studio-client
- python312Packages.dvc-studio-client.dist
- python312Packages.dvc.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.gto
- python312Packages.gto.dist
- python312Packages.hacking
- python312Packages.hacking.dist
- python312Packages.hg-git
- python312Packages.hg-git.dist
- python312Packages.jenkins-job-builder
- python312Packages.jenkins-job-builder.dist
- python312Packages.keystoneauth1
- python312Packages.keystoneauth1.dist
- python312Packages.klaus
- python312Packages.klaus.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.openstackdocstheme
- python312Packages.openstackdocstheme.dist
- python312Packages.openstacksdk
- python312Packages.openstacksdk.dist
- python312Packages.openstacksdk.man
- python312Packages.os-client-config
- python312Packages.os-client-config.dist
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
- python312Packages.oslo-metrics
- python312Packages.oslo-metrics.dist
- python312Packages.oslo-serialization
- python312Packages.oslo-serialization.dist
- python312Packages.oslo-utils
- python312Packages.oslo-utils.dist
- python312Packages.osprofiler
- python312Packages.osprofiler.dist
- python312Packages.pyghmi
- python312Packages.pyghmi.dist
- python312Packages.python-barbicanclient
- python312Packages.python-barbicanclient.dist
- python312Packages.python-cinderclient
- python312Packages.python-cinderclient.dist
- python312Packages.python-glanceclient
- python312Packages.python-glanceclient.dist
- python312Packages.python-jenkins
- python312Packages.python-jenkins.dist
- python312Packages.python-keystoneclient
- python312Packages.python-keystoneclient.dist
- python312Packages.python-novaclient
- python312Packages.python-novaclient.dist
- python312Packages.python-swiftclient
- python312Packages.python-swiftclient.dist
- python312Packages.scmrepo
- python312Packages.scmrepo.dist
- python312Packages.simplekv
- python312Packages.simplekv.dist
- python312Packages.stestr
- python312Packages.stestr.dist
- python312Packages.swh-model
- python312Packages.swh-model.dist
- python312Packages.tempest
- python312Packages.tempest.dist
- python313Packages.check-manifest
- python313Packages.check-manifest.dist
- python313Packages.cliff
- python313Packages.cliff.dist
- python313Packages.debtcollector
- python313Packages.debtcollector.dist
- python313Packages.dulwich
- python313Packages.dulwich.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvc-studio-client
- python313Packages.dvc-studio-client.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.gto
- python313Packages.gto.dist
- python313Packages.hacking
- python313Packages.hacking.dist
- python313Packages.hg-git
- python313Packages.hg-git.dist
- python313Packages.keystoneauth1
- python313Packages.keystoneauth1.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.openstackdocstheme
- python313Packages.openstackdocstheme.dist
- python313Packages.openstacksdk
- python313Packages.openstacksdk.dist
- python313Packages.openstacksdk.man
- python313Packages.os-client-config
- python313Packages.os-client-config.dist
- python313Packages.oslo-concurrency
- python313Packages.oslo-concurrency.dist
- python313Packages.oslo-config
- python313Packages.oslo-config.dist
- python313Packages.oslo-context
- python313Packages.oslo-context.dist
- python313Packages.oslo-db
- python313Packages.oslo-db.dist
- python313Packages.oslo-i18n
- python313Packages.oslo-i18n.dist
- python313Packages.oslo-log
- python313Packages.oslo-log.dist
- python313Packages.oslo-metrics
- python313Packages.oslo-metrics.dist
- python313Packages.oslo-serialization
- python313Packages.oslo-serialization.dist
- python313Packages.oslo-utils
- python313Packages.oslo-utils.dist
- python313Packages.osprofiler
- python313Packages.osprofiler.dist
- python313Packages.pyghmi
- python313Packages.pyghmi.dist
- python313Packages.python-cinderclient
- python313Packages.python-cinderclient.dist
- python313Packages.python-jenkins
- python313Packages.python-jenkins.dist
- python313Packages.python-keystoneclient
- python313Packages.python-keystoneclient.dist
- python313Packages.python-novaclient
- python313Packages.python-novaclient.dist
- swiftclient (python313Packages.python-swiftclient)
- swiftclient.dist (python313Packages.python-swiftclient.dist)
- python313Packages.scmrepo
- python313Packages.scmrepo.dist
- python313Packages.simplekv
- python313Packages.simplekv.dist
- python313Packages.stestr
- python313Packages.stestr.dist
- python313Packages.swh-model
- python313Packages.swh-model.dist
- python313Packages.tempest
- python313Packages.tempest.dist
- reno
- reno.dist
- silver-platter
- silver-platter.dist
- vcstool
- vcstool.dist
- xandikos
- xandikos.dist

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_1
- netbox_4_2

  :x: 11 packages failed to build:

- calendar-cli
- calendar-cli.dist
- errands
- python312Packages.caldav
- python312Packages.caldav.dist
- python312Packages.pygerber
- python312Packages.pygerber.dist
- python313Packages.caldav
- python313Packages.caldav.dist
- python313Packages.pygerber
- python313Packages.pygerber.dist

  :white_check_mark: 293 packages built:

- barbicanclient (python313Packages.python-barbicanclient)
- barbicanclient.dist (python313Packages.python-barbicanclient.dist)
- bashate
- bashate.dist
- breezy (python313Packages.breezy)
- breezy.dist (python313Packages.breezy.dist)
- cabal2nix
- devpi-client
- devpi-client.dist
- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- git-dumper
- git-dumper.dist
- glanceclient (python313Packages.python-glanceclient)
- glanceclient.dist (python313Packages.python-glanceclient.dist)
- haskellPackages.cabal2nix-unstable
- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- html5validator
- html5validator.dist
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- jenkins-job-builder (python313Packages.jenkins-job-builder)
- jenkins-job-builder.dist (python313Packages.jenkins-job-builder.dist)
- klaus (python313Packages.klaus)
- klaus.dist (python313Packages.klaus.dist)
- kolla
- kolla.dist
- luarocks-packages-updater
- luarocks-packages-updater.dist
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- netbox (netbox_4_3)
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- nix-update-source.dist
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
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
- python312Packages.breezy
- python312Packages.breezy.dist
- python312Packages.check-manifest
- python312Packages.check-manifest.dist
- python312Packages.cliff
- python312Packages.cliff.dist
- python312Packages.debtcollector
- python312Packages.debtcollector.dist
- python312Packages.dulwich
- python312Packages.dulwich.dist
- python312Packages.dvc
- python312Packages.dvc-hdfs
- python312Packages.dvc-hdfs.dist
- python312Packages.dvc-studio-client
- python312Packages.dvc-studio-client.dist
- python312Packages.dvc.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.gto
- python312Packages.gto.dist
- python312Packages.hacking
- python312Packages.hacking.dist
- python312Packages.hg-git
- python312Packages.hg-git.dist
- python312Packages.jenkins-job-builder
- python312Packages.jenkins-job-builder.dist
- python312Packages.keystoneauth1
- python312Packages.keystoneauth1.dist
- python312Packages.klaus
- python312Packages.klaus.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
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
- python312Packages.oslo-metrics
- python312Packages.oslo-metrics.dist
- python312Packages.oslo-serialization
- python312Packages.oslo-serialization.dist
- python312Packages.oslo-utils
- python312Packages.oslo-utils.dist
- python312Packages.osprofiler
- python312Packages.osprofiler.dist
- python312Packages.pyghmi
- python312Packages.pyghmi.dist
- python312Packages.python-aodhclient
- python312Packages.python-aodhclient.dist
- python312Packages.python-barbicanclient
- python312Packages.python-barbicanclient.dist
- python312Packages.python-cinderclient
- python312Packages.python-cinderclient.dist
- python312Packages.python-designateclient
- python312Packages.python-designateclient.dist
- python312Packages.python-glanceclient
- python312Packages.python-glanceclient.dist
- python312Packages.python-heatclient
- python312Packages.python-heatclient.dist
- python312Packages.python-ironicclient
- python312Packages.python-ironicclient.dist
- python312Packages.python-jenkins
- python312Packages.python-jenkins.dist
- python312Packages.python-keystoneclient
- python312Packages.python-keystoneclient.dist
- python312Packages.python-magnumclient
- python312Packages.python-magnumclient.dist
- python312Packages.python-manilaclient
- python312Packages.python-manilaclient.dist
- python312Packages.python-mistralclient
- python312Packages.python-mistralclient.dist
- python312Packages.python-neutronclient
- python312Packages.python-neutronclient.dist
- python312Packages.python-novaclient
- python312Packages.python-novaclient.dist
- python312Packages.python-octaviaclient
- python312Packages.python-octaviaclient.dist
- python312Packages.python-openstackclient
- python312Packages.python-openstackclient.dist
- python312Packages.python-swiftclient
- python312Packages.python-swiftclient.dist
- python312Packages.python-troveclient
- python312Packages.python-troveclient.dist
- python312Packages.python-watcherclient
- python312Packages.python-watcherclient.dist
- python312Packages.python-zaqarclient
- python312Packages.python-zaqarclient.dist
- python312Packages.python-zunclient
- python312Packages.python-zunclient.dist
- python312Packages.scmrepo
- python312Packages.scmrepo.dist
- python312Packages.simplekv
- python312Packages.simplekv.dist
- python312Packages.stestr
- python312Packages.stestr.dist
- python312Packages.swh-model
- python312Packages.swh-model.dist
- python312Packages.tempest
- python312Packages.tempest.dist
- python313Packages.check-manifest
- python313Packages.check-manifest.dist
- python313Packages.cliff
- python313Packages.cliff.dist
- python313Packages.debtcollector
- python313Packages.debtcollector.dist
- python313Packages.dulwich
- python313Packages.dulwich.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvc-studio-client
- python313Packages.dvc-studio-client.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.gto
- python313Packages.gto.dist
- python313Packages.hacking
- python313Packages.hacking.dist
- python313Packages.hg-git
- python313Packages.hg-git.dist
- python313Packages.keystoneauth1
- python313Packages.keystoneauth1.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.openstackdocstheme
- python313Packages.openstackdocstheme.dist
- python313Packages.openstacksdk
- python313Packages.openstacksdk.dist
- python313Packages.openstacksdk.man
- python313Packages.os-client-config
- python313Packages.os-client-config.dist
- python313Packages.osc-lib
- python313Packages.osc-lib.dist
- python313Packages.osc-placement
- python313Packages.osc-placement.dist
- python313Packages.oslo-concurrency
- python313Packages.oslo-concurrency.dist
- python313Packages.oslo-config
- python313Packages.oslo-config.dist
- python313Packages.oslo-context
- python313Packages.oslo-context.dist
- python313Packages.oslo-db
- python313Packages.oslo-db.dist
- python313Packages.oslo-i18n
- python313Packages.oslo-i18n.dist
- python313Packages.oslo-log
- python313Packages.oslo-log.dist
- python313Packages.oslo-metrics
- python313Packages.oslo-metrics.dist
- python313Packages.oslo-serialization
- python313Packages.oslo-serialization.dist
- python313Packages.oslo-utils
- python313Packages.oslo-utils.dist
- python313Packages.osprofiler
- python313Packages.osprofiler.dist
- python313Packages.pyghmi
- python313Packages.pyghmi.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- python313Packages.python-cinderclient
- python313Packages.python-cinderclient.dist
- python313Packages.python-designateclient
- python313Packages.python-designateclient.dist
- python313Packages.python-jenkins
- python313Packages.python-jenkins.dist
- python313Packages.python-keystoneclient
- python313Packages.python-keystoneclient.dist
- python313Packages.python-neutronclient
- python313Packages.python-neutronclient.dist
- python313Packages.python-novaclient
- python313Packages.python-novaclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- swiftclient (python313Packages.python-swiftclient)
- swiftclient.dist (python313Packages.python-swiftclient.dist)
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- watcherclient (python313Packages.python-watcherclient)
- watcherclient.dist (python313Packages.python-watcherclient.dist)
- python313Packages.python-zaqarclient
- python313Packages.python-zaqarclient.dist
- zunclient (python313Packages.python-zunclient)
- zunclient.dist (python313Packages.python-zunclient.dist)
- python313Packages.scmrepo
- python313Packages.scmrepo.dist
- python313Packages.simplekv
- python313Packages.simplekv.dist
- python313Packages.stestr
- python313Packages.stestr.dist
- python313Packages.swh-model
- python313Packages.swh-model.dist
- python313Packages.tempest
- python313Packages.tempest.dist
- reno
- reno.dist
- silver-platter
- silver-platter.dist
- vcstool
- vcstool.dist
- xandikos
- xandikos.dist

---

Error logs: `x86_64-darwin`

python312Packages.caldav
<pre>ERROR tests/test_caldav.py::TestForServerLocalXandikos::testSetDue - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testCreateJournalListAndJournalEntry - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testCreateTaskListAndTodo - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodos - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoDatesearch - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoCompletion - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoRecurringCompleteSafe - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoRecurringCompleteThisandfuture - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testUtf8Event - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testUnicodeEvent - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testSetCalendarProperties - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testLookupEvent - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testCreateOverwriteDeleteEvent - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testDateSearchAndFreeBusy - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testRecurringDateSearch - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testRecurringDateWithExceptionSearch - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testEditSingleRecurrence - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testOffsetURL - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testObjects - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================== 44 passed, 1 skipped, 46 errors in 48.67s ===================</pre>

python312Packages.osc-lib
<pre> - Passed: 224
 - Skipped: 1
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 4
Sum of execute time for each test: 1.0602 sec.

==============
Worker Balance
==============
 - Worker 0 (11 tests) => 0:00:00.020082
 - Worker 1 (17 tests) => 0:00:00.157258
 - Worker 2 (29 tests) => 0:00:00.182754
 - Worker 3 (17 tests) => 0:00:00.154930
 - Worker 4 (65 tests) => 0:00:00.108963
 - Worker 5 (14 tests) => 0:00:00.152096
 - Worker 6 (21 tests) => 0:00:00.268578
 - Worker 7 (26 tests) => 0:00:00.017680
 - Worker 8 (17 tests) => 0:00:00.013079
 - Worker 9 (12 tests) => 0:00:00.087980</pre>

python312Packages.pygerber
<pre>                    err_filename = None
                else:
                    err_filename = orig_executable
                if errno_num != 0:
                    err_msg = os.strerror(errno_num)
                if err_filename is not None:
>                   raise child_exception_type(errno_num, err_msg, err_filename)
E                   FileNotFoundError: [Errno 2] No such file or directory: 'open'

/nix/store/q2y1zwszjmsap7r6nbk4dxbcsm47abfx-python3-3.12.11/lib/python3.12/subprocess.py:1955: FileNotFoundError
------------------------------ Captured log call -------------------------------
DEBUG    root:tokenizer.py:38 Created %s GerberX3 tokenizer.
DEBUG    root:tokenizer.py:38 Created %s GerberX3 tokenizer.
DEBUG    root:tokenizer.py:38 Created %s GerberX3 tokenizer.
DEBUG    root:tokenizer.py:38 Created %s GerberX3 tokenizer.
DEBUG    PIL.PngImagePlugin:PngImagePlugin.py:200 STREAM b'IHDR' 16 13
DEBUG    PIL.PngImagePlugin:PngImagePlugin.py:200 STREAM b'IDAT' 41 15498
=========================== short test summary info ============================
FAILED test/gerberx3/test_console/test_commands.py::test_project_render_with_file_type_tags - FileNotFoundError: [Errno 2] No such file or directory: 'open'
======= 1 failed, 426 passed, 2 skipped, 8 xfailed, 1 xpassed in 41.27s ========</pre>

python313Packages.caldav
<pre>ERROR tests/test_caldav.py::TestForServerLocalXandikos::testSetDue - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testCreateJournalListAndJournalEntry - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testCreateTaskListAndTodo - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodos - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoDatesearch - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoCompletion - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoRecurringCompleteSafe - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoRecurringCompleteThisandfuture - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testUtf8Event - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testUnicodeEvent - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testSetCalendarProperties - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testLookupEvent - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testCreateOverwriteDeleteEvent - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testDateSearchAndFreeBusy - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testRecurringDateSearch - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testRecurringDateWithExceptionSearch - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testEditSingleRecurrence - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testOffsetURL - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testObjects - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================== 44 passed, 1 skipped, 46 errors in 46.33s ===================</pre>

python313Packages.osc-lib
<pre> - Passed: 224
 - Skipped: 1
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 4
Sum of execute time for each test: 0.8502 sec.

==============
Worker Balance
==============
 - Worker 0 (11 tests) => 0:00:00.016272
 - Worker 1 (17 tests) => 0:00:00.157352
 - Worker 2 (29 tests) => 0:00:00.169789
 - Worker 3 (17 tests) => 0:00:00.047912
 - Worker 4 (65 tests) => 0:00:00.066276
 - Worker 5 (14 tests) => 0:00:00.095598
 - Worker 6 (21 tests) => 0:00:00.249053
 - Worker 7 (26 tests) => 0:00:00.080654
 - Worker 8 (17 tests) => 0:00:00.005362
 - Worker 9 (12 tests) => 0:00:00.032317</pre>

python313Packages.pygerber
<pre>                    err_filename = None
                else:
                    err_filename = orig_executable
                if errno_num != 0:
                    err_msg = os.strerror(errno_num)
                if err_filename is not None:
>                   raise child_exception_type(errno_num, err_msg, err_filename)
E                   FileNotFoundError: [Errno 2] No such file or directory: 'open'

/nix/store/il3s6rjh49l9ccg1nlqm93w67lcnfmqn-python3-3.13.4/lib/python3.13/subprocess.py:1972: FileNotFoundError
------------------------------ Captured log call -------------------------------
DEBUG    root:tokenizer.py:38 Created %s GerberX3 tokenizer.
DEBUG    root:tokenizer.py:38 Created %s GerberX3 tokenizer.
DEBUG    root:tokenizer.py:38 Created %s GerberX3 tokenizer.
DEBUG    root:tokenizer.py:38 Created %s GerberX3 tokenizer.
DEBUG    PIL.PngImagePlugin:PngImagePlugin.py:200 STREAM b'IHDR' 16 13
DEBUG    PIL.PngImagePlugin:PngImagePlugin.py:200 STREAM b'IDAT' 41 15498
=========================== short test summary info ============================
FAILED test/gerberx3/test_console/test_commands.py::test_project_render_with_file_type_tags - FileNotFoundError: [Errno 2] No such file or directory: 'open'
======= 1 failed, 426 passed, 2 skipped, 8 xfailed, 1 xpassed in 31.81s ========</pre>

---

Error logs: `aarch64-darwin`

python312Packages.caldav
<pre>ERROR tests/test_caldav.py::TestForServerLocalXandikos::testSetDue - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testCreateJournalListAndJournalEntry - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testCreateTaskListAndTodo - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodos - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoDatesearch - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoCompletion - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoRecurringCompleteSafe - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoRecurringCompleteThisandfuture - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testUtf8Event - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testUnicodeEvent - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testSetCalendarProperties - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testLookupEvent - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testCreateOverwriteDeleteEvent - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testDateSearchAndFreeBusy - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testRecurringDateSearch - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testRecurringDateWithExceptionSearch - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testEditSingleRecurrence - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testOffsetURL - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testObjects - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================== 44 passed, 1 skipped, 46 errors in 17.12s ===================</pre>

python312Packages.pygerber
<pre>                    err_filename = None
                else:
                    err_filename = orig_executable
                if errno_num != 0:
                    err_msg = os.strerror(errno_num)
                if err_filename is not None:
>                   raise child_exception_type(errno_num, err_msg, err_filename)
E                   FileNotFoundError: [Errno 2] No such file or directory: 'open'

/nix/store/q54d9qqlb27g2nf9ja4zsa89gl7b3yvm-python3-3.12.11/lib/python3.12/subprocess.py:1955: FileNotFoundError
------------------------------ Captured log call -------------------------------
DEBUG    root:tokenizer.py:38 Created %s GerberX3 tokenizer.
DEBUG    root:tokenizer.py:38 Created %s GerberX3 tokenizer.
DEBUG    root:tokenizer.py:38 Created %s GerberX3 tokenizer.
DEBUG    root:tokenizer.py:38 Created %s GerberX3 tokenizer.
DEBUG    PIL.PngImagePlugin:PngImagePlugin.py:200 STREAM b'IHDR' 16 13
DEBUG    PIL.PngImagePlugin:PngImagePlugin.py:200 STREAM b'IDAT' 41 15498
=========================== short test summary info ============================
FAILED test/gerberx3/test_console/test_commands.py::test_project_render_with_file_type_tags - FileNotFoundError: [Errno 2] No such file or directory: 'open'
======= 1 failed, 426 passed, 2 skipped, 8 xfailed, 1 xpassed in 40.43s ========</pre>

python313Packages.caldav
<pre>ERROR tests/test_caldav.py::TestForServerLocalXandikos::testSetDue - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testCreateJournalListAndJournalEntry - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testCreateTaskListAndTodo - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodos - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoDatesearch - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoCompletion - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoRecurringCompleteSafe - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoRecurringCompleteThisandfuture - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testUtf8Event - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testUnicodeEvent - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testSetCalendarProperties - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testLookupEvent - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testCreateOverwriteDeleteEvent - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testDateSearchAndFreeBusy - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testRecurringDateSearch - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testRecurringDateWithExceptionSearch - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testEditSingleRecurrence - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testOffsetURL - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testObjects - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================== 44 passed, 1 skipped, 46 errors in 20.70s ===================</pre>

python313Packages.pygerber
<pre>                    err_filename = None
                else:
                    err_filename = orig_executable
                if errno_num != 0:
                    err_msg = os.strerror(errno_num)
                if err_filename is not None:
>                   raise child_exception_type(errno_num, err_msg, err_filename)
E                   FileNotFoundError: [Errno 2] No such file or directory: 'open'

/nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4/lib/python3.13/subprocess.py:1972: FileNotFoundError
------------------------------ Captured log call -------------------------------
DEBUG    root:tokenizer.py:38 Created %s GerberX3 tokenizer.
DEBUG    root:tokenizer.py:38 Created %s GerberX3 tokenizer.
DEBUG    root:tokenizer.py:38 Created %s GerberX3 tokenizer.
DEBUG    root:tokenizer.py:38 Created %s GerberX3 tokenizer.
DEBUG    PIL.PngImagePlugin:PngImagePlugin.py:200 STREAM b'IHDR' 16 13
DEBUG    PIL.PngImagePlugin:PngImagePlugin.py:200 STREAM b'IDAT' 41 15498
=========================== short test summary info ============================
FAILED test/gerberx3/test_console/test_commands.py::test_project_render_with_file_type_tags - FileNotFoundError: [Errno 2] No such file or directory: 'open'
======= 1 failed, 426 passed, 2 skipped, 8 xfailed, 1 xpassed in 23.44s ========</pre>
