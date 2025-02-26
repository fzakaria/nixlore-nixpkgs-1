From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.stevedore: 5.4.0 -> 5.4.1
Date: Wed, 26 Feb 2025 18:35:02 +0000
Message-ID: <385117.c2685876010@nixpkgs.nixlore.dev>
In-Reply-To: <385117@nixpkgs.nixlore.dev>
References: <385117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385117#issuecomment-2685876010
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 385117`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- python312Packages.subunit2sql
- python312Packages.subunit2sql.dist

  :x: 19 packages failed to build:

- localstack (python312Packages.localstack)
- localstack.dist (python312Packages.localstack.dist)
- mpvScripts.autosub
- papis (python312Packages.papis)
- papis.dist (python312Packages.papis.dist)
- python312Packages.localstack-ext
- python312Packages.localstack-ext.dist
- python312Packages.subliminal
- python312Packages.subliminal.dist
- python313Packages.localstack
- python313Packages.localstack-ext
- python313Packages.localstack-ext.dist
- python313Packages.localstack.dist
- python313Packages.papis
- python313Packages.papis.dist
- python313Packages.subliminal
- python313Packages.subliminal.dist
- python313Packages.virtualenvwrapper
- python313Packages.virtualenvwrapper.dist

  :white_check_mark: 134 packages built:

- bandit (python312Packages.bandit)
- bandit.dist (python312Packages.bandit.dist)
- barbicanclient (python312Packages.python-barbicanclient)
- barbicanclient.dist (python312Packages.python-barbicanclient.dist)
- bashate
- bashate.dist
- glanceclient (python312Packages.python-glanceclient)
- glanceclient.dist (python312Packages.python-glanceclient.dist)
- heatclient (python312Packages.python-heatclient)
- heatclient.dist (python312Packages.python-heatclient.dist)
- home-assistant-component-tests.nx584
- html5validator
- html5validator.dist
- ironicclient (python312Packages.python-ironicclient)
- ironicclient.dist (python312Packages.python-ironicclient.dist)
- jenkins-job-builder (python312Packages.jenkins-job-builder)
- jenkins-job-builder.dist (python312Packages.jenkins-job-builder.dist)
- kolla
- kolla.dist
- magnumclient (python312Packages.python-magnumclient)
- magnumclient.dist (python312Packages.python-magnumclient.dist)
- manilaclient (python312Packages.python-manilaclient)
- manilaclient.dist (python312Packages.python-manilaclient.dist)
- mistralclient (python312Packages.python-mistralclient)
- mistralclient.dist (python312Packages.python-mistralclient.dist)
- nox
- nox.dist
- openstackclient (python312Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python312Packages.python-openstackclient.dist)
- python312Packages.bugwarrior
- python312Packages.bugwarrior.dist
- python312Packages.cliff
- python312Packages.cliff.dist
- python312Packages.doc8
- python312Packages.doc8.dist
- python312Packages.dogpile-cache
- python312Packages.dogpile-cache.dist
- python312Packages.e3-core
- python312Packages.e3-core.dist
- python312Packages.e3-testsuite
- python312Packages.e3-testsuite.dist
- python312Packages.hacking
- python312Packages.hacking.dist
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
- python312Packages.plux
- python312Packages.plux.dist
- python312Packages.pynx584
- python312Packages.pynx584.dist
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
- python312Packages.stestr
- python312Packages.stestr.dist
- python312Packages.stevedore
- python312Packages.stevedore.dist
- python312Packages.tempest
- python312Packages.tempest.dist
- python312Packages.tern
- python312Packages.tern.dist
- python312Packages.virtualenvwrapper
- python312Packages.virtualenvwrapper.dist
- python313Packages.bandit
- python313Packages.bandit.dist
- python313Packages.doc8
- python313Packages.doc8.dist
- python313Packages.dogpile-cache
- python313Packages.dogpile-cache.dist
- python313Packages.e3-core
- python313Packages.e3-core.dist
- python313Packages.e3-testsuite
- python313Packages.e3-testsuite.dist
- python313Packages.plux
- python313Packages.plux.dist
- python313Packages.pynx584
- python313Packages.pynx584.dist
- python313Packages.stevedore
- python313Packages.stevedore.dist
- python313Packages.tern
- python313Packages.tern.dist
- reno
- reno.dist
