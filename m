From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.stevedore: 5.1.0 -> 5.2.0
Date: Sat, 24 Feb 2024 17:11:45 +0000
Message-ID: <291186.c1962425643@nixpkgs.nixlore.dev>
In-Reply-To: <291186@nixpkgs.nixlore.dev>
References: <291186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291186#issuecomment-1962425643
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 291186` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  64 packages failed to build:

- glanceclient (python311Packages.python-glanceclient)
- glanceclient.dist (python311Packages.python-glanceclient.dist)
- localstack (python311Packages.localstack)
- localstack.dist (python311Packages.localstack.dist)
- prospector
- prospector.dist
- python311Packages.localstack-ext
- python311Packages.localstack-ext.dist
- python311Packages.subliminal
- python311Packages.subliminal.dist
- python311Packages.subunit2sql
- python311Packages.subunit2sql.dist
- python312Packages.cliff
- python312Packages.cliff.dist
- python312Packages.hacking
- python312Packages.hacking.dist
- python312Packages.keystoneauth1
- python312Packages.keystoneauth1.dist
- python312Packages.localstack
- python312Packages.localstack-ext
- python312Packages.localstack-ext.dist
- python312Packages.localstack.dist
- python312Packages.openstacksdk
- python312Packages.openstacksdk.dist
- python312Packages.osc-lib
- python312Packages.osc-lib.dist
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
- python312Packages.python-cinderclient
- python312Packages.python-cinderclient.dist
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
- python312Packages.python-manilaclient
- python312Packages.python-manilaclient.dist
- python312Packages.python-novaclient
- python312Packages.python-novaclient.dist
- python312Packages.python-openstackclient
- python312Packages.python-openstackclient.dist
- python312Packages.python-swiftclient
- python312Packages.python-swiftclient.dist
- python312Packages.stestr
- python312Packages.stestr.dist
- python312Packages.virtualenvwrapper
- python312Packages.virtualenvwrapper.dist

  90 packages built:

- bandit (python311Packages.bandit)
- bandit.dist (python311Packages.bandit.dist)
- heatclient (python311Packages.python-heatclient)
- heatclient.dist (python311Packages.python-heatclient.dist)
- html5validator
- html5validator.dist
- ironicclient (python311Packages.python-ironicclient)
- ironicclient.dist (python311Packages.python-ironicclient.dist)
- jenkins-job-builder (python311Packages.jenkins-job-builder)
- jenkins-job-builder.dist (python311Packages.jenkins-job-builder.dist)
- manilaclient (python311Packages.python-manilaclient)
- manilaclient.dist (python311Packages.python-manilaclient.dist)
- nox
- nox.dist
- openstackclient (python311Packages.python-openstackclient)
- openstackclient.dist (python311Packages.python-openstackclient.dist)
- papis (python311Packages.papis)
- papis.dist (python311Packages.papis.dist)
- python311Packages.bugwarrior
- python311Packages.bugwarrior.dist
- python311Packages.cliff
- python311Packages.cliff.dist
- python311Packages.doc8
- python311Packages.doc8.dist
- python311Packages.dogpile-cache
- python311Packages.dogpile-cache.dist
- python311Packages.e3-core
- python311Packages.e3-core.dist
- python311Packages.hacking
- python311Packages.hacking.dist
- python311Packages.keystoneauth1
- python311Packages.keystoneauth1.dist
- python311Packages.openstacksdk
- python311Packages.openstacksdk.dist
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
- python311Packages.plux
- python311Packages.plux.dist
- python311Packages.pynx584
- python311Packages.pynx584.dist
- python311Packages.python-cinderclient
- python311Packages.python-cinderclient.dist
- python311Packages.python-jenkins
- python311Packages.python-jenkins.dist
- python311Packages.python-keystoneclient
- python311Packages.python-keystoneclient.dist
- python311Packages.python-novaclient
- python311Packages.python-novaclient.dist
- swiftclient (python311Packages.python-swiftclient)
- swiftclient.dist (python311Packages.python-swiftclient.dist)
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
- python312Packages.doc8
- python312Packages.doc8.dist
- python312Packages.dogpile-cache
- python312Packages.dogpile-cache.dist
- python312Packages.e3-core
- python312Packages.e3-core.dist
- python312Packages.papis
- python312Packages.papis.dist
- python312Packages.plux
- python312Packages.plux.dist
- python312Packages.pynx584
- python312Packages.pynx584.dist
- python312Packages.stevedore
- python312Packages.stevedore.dist
