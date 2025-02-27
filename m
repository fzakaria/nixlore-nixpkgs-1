From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.{oslo-{concurrency,utils},swift}: use libredirect.hook
Date: Thu, 27 Feb 2025 22:55:45 +0000
Message-ID: <385605.c2689297760@nixpkgs.nixlore.dev>
In-Reply-To: <385605@nixpkgs.nixlore.dev>
References: <385605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385605#issuecomment-2689297760
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 385605`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- python312Packages.subunit2sql
- python312Packages.subunit2sql.dist

  :white_check_mark: 71 packages built:

- barbicanclient (python312Packages.python-barbicanclient)
- barbicanclient.dist (python312Packages.python-barbicanclient.dist)
- glanceclient (python312Packages.python-glanceclient)
- glanceclient.dist (python312Packages.python-glanceclient.dist)
- heatclient (python312Packages.python-heatclient)
- heatclient.dist (python312Packages.python-heatclient.dist)
- ironicclient (python312Packages.python-ironicclient)
- ironicclient.dist (python312Packages.python-ironicclient.dist)
- magnumclient (python312Packages.python-magnumclient)
- magnumclient.dist (python312Packages.python-magnumclient.dist)
- manilaclient (python312Packages.python-manilaclient)
- manilaclient.dist (python312Packages.python-manilaclient.dist)
- mistralclient (python312Packages.python-mistralclient)
- mistralclient.dist (python312Packages.python-mistralclient.dist)
- openstackclient (python312Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python312Packages.python-openstackclient.dist)
- python312Packages.keystoneauth1
- python312Packages.keystoneauth1.dist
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
- python312Packages.oslo-db
- python312Packages.oslo-db.dist
- python312Packages.oslo-log
- python312Packages.oslo-log.dist
- python312Packages.oslo-serialization
- python312Packages.oslo-serialization.dist
- python312Packages.oslo-utils
- python312Packages.oslo-utils.dist
- python312Packages.osprofiler
- python312Packages.osprofiler.dist
- python312Packages.python-aodhclient
- python312Packages.python-aodhclient.dist
- python312Packages.python-cinderclient
- python312Packages.python-cinderclient.dist
- python312Packages.python-designateclient
- python312Packages.python-designateclient.dist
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
- python312Packages.swift
- python312Packages.swift.dist
- python312Packages.tempest
- python312Packages.tempest.dist
- python313Packages.swift
- python313Packages.swift.dist

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- python312Packages.subunit2sql
- python312Packages.subunit2sql.dist

  :white_check_mark: 71 packages built:

- barbicanclient (python312Packages.python-barbicanclient)
- barbicanclient.dist (python312Packages.python-barbicanclient.dist)
- glanceclient (python312Packages.python-glanceclient)
- glanceclient.dist (python312Packages.python-glanceclient.dist)
- heatclient (python312Packages.python-heatclient)
- heatclient.dist (python312Packages.python-heatclient.dist)
- ironicclient (python312Packages.python-ironicclient)
- ironicclient.dist (python312Packages.python-ironicclient.dist)
- magnumclient (python312Packages.python-magnumclient)
- magnumclient.dist (python312Packages.python-magnumclient.dist)
- manilaclient (python312Packages.python-manilaclient)
- manilaclient.dist (python312Packages.python-manilaclient.dist)
- mistralclient (python312Packages.python-mistralclient)
- mistralclient.dist (python312Packages.python-mistralclient.dist)
- openstackclient (python312Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python312Packages.python-openstackclient.dist)
- python312Packages.keystoneauth1
- python312Packages.keystoneauth1.dist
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
- python312Packages.oslo-db
- python312Packages.oslo-db.dist
- python312Packages.oslo-log
- python312Packages.oslo-log.dist
- python312Packages.oslo-serialization
- python312Packages.oslo-serialization.dist
- python312Packages.oslo-utils
- python312Packages.oslo-utils.dist
- python312Packages.osprofiler
- python312Packages.osprofiler.dist
- python312Packages.python-aodhclient
- python312Packages.python-aodhclient.dist
- python312Packages.python-cinderclient
- python312Packages.python-cinderclient.dist
- python312Packages.python-designateclient
- python312Packages.python-designateclient.dist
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
- python312Packages.swift
- python312Packages.swift.dist
- python312Packages.tempest
- python312Packages.tempest.dist
- python313Packages.swift
- python313Packages.swift.dist

---
### `x86_64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- python312Packages.subunit2sql
- python312Packages.subunit2sql.dist

  :x: 34 packages failed to build:

- heatclient (python312Packages.python-heatclient)
- heatclient.dist (python312Packages.python-heatclient.dist)
- ironicclient (python312Packages.python-ironicclient)
- ironicclient.dist (python312Packages.python-ironicclient.dist)
- magnumclient (python312Packages.python-magnumclient)
- magnumclient.dist (python312Packages.python-magnumclient.dist)
- manilaclient (python312Packages.python-manilaclient)
- manilaclient.dist (python312Packages.python-manilaclient.dist)
- mistralclient (python312Packages.python-mistralclient)
- mistralclient.dist (python312Packages.python-mistralclient.dist)
- openstackclient (python312Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python312Packages.python-openstackclient.dist)
- python312Packages.osc-lib
- python312Packages.osc-lib.dist
- python312Packages.osc-placement
- python312Packages.osc-placement.dist
- python312Packages.python-aodhclient
- python312Packages.python-aodhclient.dist
- python312Packages.python-designateclient
- python312Packages.python-designateclient.dist
- python312Packages.python-neutronclient
- python312Packages.python-neutronclient.dist
- python312Packages.python-octaviaclient
- python312Packages.python-octaviaclient.dist
- troveclient (python312Packages.python-troveclient)
- troveclient.dist (python312Packages.python-troveclient.dist)
- watcherclient (python312Packages.python-watcherclient)
- watcherclient.dist (python312Packages.python-watcherclient.dist)
- python312Packages.python-zaqarclient
- python312Packages.python-zaqarclient.dist
- zunclient (python312Packages.python-zunclient)
- zunclient.dist (python312Packages.python-zunclient.dist)

  :white_check_mark: 37 packages built:

- barbicanclient (python312Packages.python-barbicanclient)
- barbicanclient.dist (python312Packages.python-barbicanclient.dist)
- glanceclient (python312Packages.python-glanceclient)
- glanceclient.dist (python312Packages.python-glanceclient.dist)
- python312Packages.keystoneauth1
- python312Packages.keystoneauth1.dist
- python312Packages.openstacksdk
- python312Packages.openstacksdk.dist
- python312Packages.openstacksdk.man
- python312Packages.os-client-config
- python312Packages.os-client-config.dist
- python312Packages.oslo-concurrency
- python312Packages.oslo-concurrency.dist
- python312Packages.oslo-db
- python312Packages.oslo-db.dist
- python312Packages.oslo-log
- python312Packages.oslo-log.dist
- python312Packages.oslo-serialization
- python312Packages.oslo-serialization.dist
- python312Packages.oslo-utils
- python312Packages.oslo-utils.dist
- python312Packages.osprofiler
- python312Packages.osprofiler.dist
- python312Packages.python-cinderclient
- python312Packages.python-cinderclient.dist
- python312Packages.python-keystoneclient
- python312Packages.python-keystoneclient.dist
- python312Packages.python-novaclient
- python312Packages.python-novaclient.dist
- swiftclient (python312Packages.python-swiftclient)
- swiftclient.dist (python312Packages.python-swiftclient.dist)
- python312Packages.swift
- python312Packages.swift.dist
- python312Packages.tempest
- python312Packages.tempest.dist
- python313Packages.swift
- python313Packages.swift.dist

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- python312Packages.subunit2sql
- python312Packages.subunit2sql.dist

  :white_check_mark: 71 packages built:

- barbicanclient (python312Packages.python-barbicanclient)
- barbicanclient.dist (python312Packages.python-barbicanclient.dist)
- glanceclient (python312Packages.python-glanceclient)
- glanceclient.dist (python312Packages.python-glanceclient.dist)
- heatclient (python312Packages.python-heatclient)
- heatclient.dist (python312Packages.python-heatclient.dist)
- ironicclient (python312Packages.python-ironicclient)
- ironicclient.dist (python312Packages.python-ironicclient.dist)
- magnumclient (python312Packages.python-magnumclient)
- magnumclient.dist (python312Packages.python-magnumclient.dist)
- manilaclient (python312Packages.python-manilaclient)
- manilaclient.dist (python312Packages.python-manilaclient.dist)
- mistralclient (python312Packages.python-mistralclient)
- mistralclient.dist (python312Packages.python-mistralclient.dist)
- openstackclient (python312Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python312Packages.python-openstackclient.dist)
- python312Packages.keystoneauth1
- python312Packages.keystoneauth1.dist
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
- python312Packages.oslo-db
- python312Packages.oslo-db.dist
- python312Packages.oslo-log
- python312Packages.oslo-log.dist
- python312Packages.oslo-serialization
- python312Packages.oslo-serialization.dist
- python312Packages.oslo-utils
- python312Packages.oslo-utils.dist
- python312Packages.osprofiler
- python312Packages.osprofiler.dist
- python312Packages.python-aodhclient
- python312Packages.python-aodhclient.dist
- python312Packages.python-cinderclient
- python312Packages.python-cinderclient.dist
- python312Packages.python-designateclient
- python312Packages.python-designateclient.dist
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
- python312Packages.swift
- python312Packages.swift.dist
- python312Packages.tempest
- python312Packages.tempest.dist
- python313Packages.swift
- python313Packages.swift.dist
