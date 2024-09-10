From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python311Packages.openstacksdk: 3.3.0 -> 4.0.0
Date: Tue, 10 Sep 2024 15:46:32 +0000
Message-ID: <338474.c2341314424@nixpkgs.nixlore.dev>
In-Reply-To: <338474@nixpkgs.nixlore.dev>
References: <338474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338474#issuecomment-2341314424
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 338474` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python311Packages.subliminal
- python311Packages.subliminal.dist
- python311Packages.subunit2sql
- python311Packages.subunit2sql.dist
- python312Packages.subliminal
- python312Packages.subliminal.dist

  10 packages failed to build:

- python311Packages.e3-core
- python311Packages.e3-core.dist
- python311Packages.e3-testsuite
- python311Packages.e3-testsuite.dist
- python311Packages.jenkins-job-builder
- python311Packages.jenkins-job-builder.dist
- python312Packages.e3-core
- python312Packages.e3-core.dist
- python312Packages.e3-testsuite
- python312Packages.e3-testsuite.dist

  140 packages built:

- ansible-builder (python312Packages.ansible-builder)
- ansible-builder.dist (python312Packages.ansible-builder.dist)
- ansible-navigator
- ansible-navigator.dist
- bandit (python312Packages.bandit)
- bandit.dist (python312Packages.bandit.dist)
- barbicanclient (python311Packages.python-barbicanclient)
- barbicanclient.dist (python311Packages.python-barbicanclient.dist)
- bashate
- bashate.dist
- glanceclient (python311Packages.python-glanceclient)
- glanceclient.dist (python311Packages.python-glanceclient.dist)
- heatclient (python311Packages.python-heatclient)
- heatclient.dist (python311Packages.python-heatclient.dist)
- home-assistant-component-tests.nx584
- ironicclient (python311Packages.python-ironicclient)
- ironicclient.dist (python311Packages.python-ironicclient.dist)
- kolla
- kolla.dist
- localstack (python312Packages.localstack)
- localstack.dist (python312Packages.localstack.dist)
- magnumclient (python311Packages.python-magnumclient)
- magnumclient.dist (python311Packages.python-magnumclient.dist)
- manilaclient (python311Packages.python-manilaclient)
- manilaclient.dist (python311Packages.python-manilaclient.dist)
- mistralclient (python311Packages.python-mistralclient)
- mistralclient.dist (python311Packages.python-mistralclient.dist)
- nox
- nox.dist
- openstackclient (python311Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python311Packages.python-openstackclient.dist)
- papis (python312Packages.papis)
- papis.dist (python312Packages.papis.dist)
- python311Packages.ansible-builder
- python311Packages.ansible-builder.dist
- python311Packages.bandit
- python311Packages.bandit.dist
- python311Packages.bindep
- python311Packages.bindep.dist
- python311Packages.bugwarrior
- python311Packages.bugwarrior.dist
- python311Packages.cliff
- python311Packages.cliff.dist
- python311Packages.debtcollector
- python311Packages.debtcollector.dist
- python311Packages.doc8
- python311Packages.doc8.dist
- python311Packages.dogpile-cache
- python311Packages.dogpile-cache.dist
- python311Packages.hacking
- python311Packages.hacking.dist
- python311Packages.keystoneauth1
- python311Packages.keystoneauth1.dist
- python311Packages.localstack
- python311Packages.localstack-ext
- python311Packages.localstack-ext.dist
- python311Packages.localstack.dist
- python311Packages.openstackdocstheme
- python311Packages.openstackdocstheme.dist
- python311Packages.openstacksdk
- python311Packages.openstacksdk.dist
- python311Packages.openstacksdk.man
- python311Packages.os-client-config
- python311Packages.os-client-config.dist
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
- python311Packages.osprofiler
- python311Packages.osprofiler.dist
- python311Packages.papis
- python311Packages.papis.dist
- python311Packages.plux
- python311Packages.plux.dist
- python311Packages.pynx584
- python311Packages.pynx584.dist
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
- python311Packages.stestr
- python311Packages.stestr.dist
- python311Packages.stevedore
- python311Packages.stevedore.dist
- python311Packages.tempest
- python311Packages.tempest.dist
- python311Packages.tern
- python311Packages.tern.dist
- python311Packages.virtualenvwrapper
- python311Packages.virtualenvwrapper.dist
- python312Packages.bindep
- python312Packages.bindep.dist
- python312Packages.doc8
- python312Packages.doc8.dist
- python312Packages.dogpile-cache
- python312Packages.dogpile-cache.dist
- python312Packages.localstack-ext
- python312Packages.localstack-ext.dist
- python312Packages.plux
- python312Packages.plux.dist
- python312Packages.pynx584
- python312Packages.pynx584.dist
- python312Packages.stevedore
- python312Packages.stevedore.dist
- python312Packages.tern
- python312Packages.tern.dist
- python312Packages.virtualenvwrapper
- python312Packages.virtualenvwrapper.dist
- reno
- reno.dist
