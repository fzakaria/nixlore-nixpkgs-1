From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jenkins-job-builder: fix build
Date: Mon, 09 Dec 2024 11:29:26 +0000
Message-ID: <363535.c2527661107@nixpkgs.nixlore.dev>
In-Reply-To: <363535@nixpkgs.nixlore.dev>
References: <363535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363535#issuecomment-2527661107
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 363535` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python311Packages.subunit2sql
- python311Packages.subunit2sql.dist
- python312Packages.subunit2sql
- python312Packages.subunit2sql.dist

  14 packages failed to build:

- python312Packages.python-cinderclient
- python312Packages.python-cinderclient.dist
- python312Packages.python-magnumclient
- python312Packages.python-magnumclient.dist
- python312Packages.python-neutronclient
- python312Packages.python-neutronclient.dist
- python312Packages.python-octaviaclient
- python312Packages.python-octaviaclient.dist
- python312Packages.python-openstackclient
- python312Packages.python-openstackclient.dist
- python312Packages.python-troveclient
- python312Packages.python-troveclient.dist
- python312Packages.swift
- python312Packages.swift.dist

  170 packages built:

- barbicanclient (python311Packages.python-barbicanclient)
- barbicanclient.dist (python311Packages.python-barbicanclient.dist)
- bashate
- bashate.dist
- glanceclient (python311Packages.python-glanceclient)
- glanceclient.dist (python311Packages.python-glanceclient.dist)
- heatclient (python311Packages.python-heatclient)
- heatclient.dist (python311Packages.python-heatclient.dist)
- html5validator
- html5validator.dist
- ironicclient (python311Packages.python-ironicclient)
- ironicclient.dist (python311Packages.python-ironicclient.dist)
- jenkins-job-builder (python312Packages.jenkins-job-builder)
- jenkins-job-builder.dist (python312Packages.jenkins-job-builder.dist)
- kolla
- kolla.dist
- magnumclient (python311Packages.python-magnumclient)
- magnumclient.dist (python311Packages.python-magnumclient.dist)
- manilaclient (python311Packages.python-manilaclient)
- manilaclient.dist (python311Packages.python-manilaclient.dist)
- mistralclient (python311Packages.python-mistralclient)
- mistralclient.dist (python311Packages.python-mistralclient.dist)
- openstackclient (python311Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python311Packages.python-openstackclient.dist)
- python311Packages.cliff
- python311Packages.cliff.dist
- python311Packages.debtcollector
- python311Packages.debtcollector.dist
- python311Packages.hacking
- python311Packages.hacking.dist
- python311Packages.jenkins-job-builder
- python311Packages.jenkins-job-builder.dist
- python311Packages.keystoneauth1
- python311Packages.keystoneauth1.dist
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
- python311Packages.stestr
- python311Packages.stestr.dist
- python311Packages.swift
- python311Packages.swift.dist
- python311Packages.tempest
- python311Packages.tempest.dist
- python312Packages.cliff
- python312Packages.cliff.dist
- python312Packages.debtcollector
- python312Packages.debtcollector.dist
- python312Packages.hacking
- python312Packages.hacking.dist
- python312Packages.keystoneauth1
- python312Packages.keystoneauth1.dist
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
- python312Packages.python-aodhclient
- python312Packages.python-aodhclient.dist
- python312Packages.python-barbicanclient
- python312Packages.python-barbicanclient.dist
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
- python312Packages.python-manilaclient
- python312Packages.python-manilaclient.dist
- python312Packages.python-mistralclient
- python312Packages.python-mistralclient.dist
- python312Packages.python-novaclient
- python312Packages.python-novaclient.dist
- python312Packages.python-swiftclient
- python312Packages.python-swiftclient.dist
- python312Packages.python-watcherclient
- python312Packages.python-watcherclient.dist
- python312Packages.python-zaqarclient
- python312Packages.python-zaqarclient.dist
- python312Packages.python-zunclient
- python312Packages.python-zunclient.dist
- python312Packages.stestr
- python312Packages.stestr.dist
- python312Packages.tempest
- python312Packages.tempest.dist
- reno
- reno.dist
