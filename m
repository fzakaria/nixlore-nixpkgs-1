From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.prettytable: 3.8.0 -> 3.9.0
Date: Sun, 05 Nov 2023 03:15:24 +0000
Message-ID: <265431.c1793620078@nixpkgs.nixlore.dev>
In-Reply-To: <265431@nixpkgs.nixlore.dev>
References: <265431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265431#issuecomment-1793620078
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 265431` at 04d3921c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages marked as broken and skipped:

- libvmi
- python310Packages.insightface
- python310Packages.oslo-db
- python310Packages.subunit2sql
- python311Packages.insightface
- python311Packages.oslo-db
- python311Packages.subunit2sql
- qemu_xen
- qemu_xen.debug
- qemu_xen.ga
- qemu_xen_4_15
- qemu_xen_4_15.debug
- qemu_xen_4_15.ga
- qubes-core-vchan-xen
- xen
- xen-slim
- xenPackages.xen-slim
- xenPackages.xen-vanilla
- xenPackages.xen_4_15-slim
- xenPackages.xen_4_15-vanilla
- xen_4_15
- xen_4_15-slim

  101 packages failed to build:

- ceph <https://gist.github.com/natsukium/8e265c595cd61092780b4ead76abee11> (ceph-dev)
- ceph-client
- ceph-csi
- ceph.dev <https://gist.github.com/natsukium/091b231082e48d8e645df672944e1091> (ceph-dev.dev)
- ceph.doc <https://gist.github.com/natsukium/429fa6aa42842dd71b2ff8dff41cf04b> (ceph-dev.doc)
- libceph <https://gist.github.com/natsukium/fde9d4c7eacc300aaa300f10c5ab973c> (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man <https://gist.github.com/natsukium/875044d3742db4275e142731230d7206> (ceph-dev.man)
- certbot-full
- dduper
- echidna
- glanceclient (python311Packages.python-glanceclient)
- glusterfs <https://gist.github.com/natsukium/ee38e5a8876c8b5f5e715c738a47e578>
- heatclient (python311Packages.python-heatclient)
- home-assistant-component-tests.honeywell
- home-assistant-component-tests.nx584
- html5validator
- ironicclient (python311Packages.python-ironicclient)
- jenkins-job-builder (python311Packages.jenkins-job-builder)
- kmymoney
- lexicon (python311Packages.dns-lexicon)
- manilaclient (python311Packages.python-manilaclient)
- nitrokey-app2
- nixops_unstable
- openstackclient (python311Packages.python-openstackclient)
- polygon-cli
- pynitrokey
- pyocd (python311Packages.pyocd)
- python310Packages.certbot-dns-ovh
- python310Packages.dns-lexicon
- python310Packages.hacking
- python310Packages.ibis-framework <https://gist.github.com/natsukium/cf9e468c8aa70ebe026b63b8ec322062>
- python310Packages.jenkins-job-builder
- python310Packages.keystoneauth1
- python310Packages.openstacksdk
- python310Packages.osc-lib
- python310Packages.oslo-concurrency
- python310Packages.oslo-config
- python310Packages.oslo-context
- python310Packages.oslo-i18n
- python310Packages.oslo-log
- python310Packages.oslo-serialization
- python310Packages.oslo-utils
- python310Packages.python-cinderclient
- python310Packages.python-glanceclient
- python310Packages.python-heatclient
- python310Packages.python-ironicclient
- python310Packages.python-jenkins
- python310Packages.python-keystoneclient
- python310Packages.python-manilaclient
- python310Packages.python-novaclient
- python310Packages.python-openstackclient
- python310Packages.python-swiftclient
- python310Packages.spsdk <https://gist.github.com/natsukium/5501dcf065580ecba31ab2335066eb71>
- python310Packages.stestr
- python310Packages.tempest
- python310Packages.tern
- python310Packages.weboob
- python310Packages.woob
- python311Packages.aigpy
- python311Packages.aiosomecomfort
- python311Packages.certbot-dns-ovh
- python311Packages.cliff
- python311Packages.duckdb-engine
- python311Packages.fiblary3-fork
- python311Packages.hacking
- python311Packages.ibis-framework
- python311Packages.ipython-sql
- python311Packages.keystoneauth1
- python311Packages.ldappool
- python311Packages.openstacksdk
- python311Packages.osc-lib
- python311Packages.oslo-concurrency
- python311Packages.oslo-config
- python311Packages.oslo-context
- python311Packages.oslo-i18n
- python311Packages.oslo-log
- python311Packages.oslo-serialization
- python311Packages.oslo-utils
- python311Packages.pynx584
- python311Packages.python-cinderclient
- python311Packages.python-jenkins
- python311Packages.python-keystoneclient
- python311Packages.python-novaclient
- swiftclient (python311Packages.python-swiftclient)
- slither-analyzer (python311Packages.slither-analyzer)
- python311Packages.softlayer
- python311Packages.spsdk
- python311Packages.stestr
- python311Packages.tempest
- python311Packages.tern
- python311Packages.weboob
- python311Packages.woob
- qemu_full
- qemu_full.debug
- qemu_full.ga
- quark-engine
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)
- sigma-cli
- tidal-dl

  19 packages built successfully:

- checkov
- creds
- hstsparser
- imdshift
- kube-hunter
- patroni
- python310Packages.aigpy
- python310Packages.aiosomecomfort
- python310Packages.cliff
- python310Packages.duckdb-engine
- python310Packages.fiblary3-fork
- python310Packages.ipython-sql
- python310Packages.ldappool
- python310Packages.prettytable
- python310Packages.pynx584
- python310Packages.pyocd
- python310Packages.slither-analyzer
- python310Packages.softlayer
- python311Packages.prettytable
