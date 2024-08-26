From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] slither-analyzer: 0.10.3 -> 0.10.4 | python312Packages.web3: 6.5.0 -> 6.20.3 | python312Packages.pyunormalize: init at 15.1.0 | python312Packages.prettytable: 3.10.1 -> 3.10.2
Date: Mon, 26 Aug 2024 21:10:55 +0000
Message-ID: <337542.c2311104262@nixpkgs.nixlore.dev>
In-Reply-To: <337542@nixpkgs.nixlore.dev>
References: <337542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337542#issuecomment-2311104262
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$ nixpkgs-review pr 337542 --print-result --build-args "--max-jobs 0 --builders @${HOME}/.config/nix/machines"

Result of `nixpkgs-review pr 337542` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- nixops_unstablePlugins.nixops-aws
- nixops_unstablePlugins.nixops-aws.dist
- python311Packages.subunit2sql
- python311Packages.subunit2sql.dist

  20 packages failed to build:

- ceph
- ceph-client
- ceph-csi
- ceph.dev
- ceph.doc
- libceph (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man
- dduper
- python311Packages.jenkins-job-builder
- python311Packages.jenkins-job-builder.dist
- qemu_full
- qemu_full.debug
- qemu_full.ga
- quickemu
- quickgui
- quickgui.debug
- quickgui.pubcache
- samba4Full
- samba4Full.dev
- samba4Full.man

  199 packages built:

- apkleaks
- apkleaks.dist
- barbicanclient (python311Packages.python-barbicanclient)
- barbicanclient.dist (python311Packages.python-barbicanclient.dist)
- certbot-full
- checkov
- checkov.dist
- creds
- creds.dist
- echidna
- glanceclient (python311Packages.python-glanceclient)
- glanceclient.dist (python311Packages.python-glanceclient.dist)
- glusterfs
- heatclient (python311Packages.python-heatclient)
- heatclient.dist (python311Packages.python-heatclient.dist)
- home-assistant-component-tests.honeywell
- home-assistant-component-tests.nx584
- hstsparser
- hstsparser.dist
- imdshift
- imdshift.dist
- ironicclient (python311Packages.python-ironicclient)
- ironicclient.dist (python311Packages.python-ironicclient.dist)
- jadx
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- kmymoney
- kolla
- kolla.dist
- kube-hunter
- kube-hunter.dist
- lexicon (python312Packages.dns-lexicon)
- lexicon.dist (python312Packages.dns-lexicon.dist)
- manilaclient (python311Packages.python-manilaclient)
- manilaclient.dist (python311Packages.python-manilaclient.dist)
- nitrokey-app2
- nitrokey-app2.dist
- nixops_unstablePlugins.nixops-digitalocean
- nixops_unstablePlugins.nixops-digitalocean.dist
- nixops_unstablePlugins.nixops-encrypted-links
- nixops_unstablePlugins.nixops-encrypted-links.dist
- nixops_unstablePlugins.nixops-hercules-ci
- nixops_unstablePlugins.nixops-hercules-ci.dist
- nixops_unstablePlugins.nixops-vbox
- nixops_unstablePlugins.nixops-vbox.dist
- nixops_unstablePlugins.nixos-modules-contrib
- nixops_unstablePlugins.nixos-modules-contrib.dist
- nixops_unstable_full
- nixops_unstable_full.dist
- nixops_unstable_minimal
- nixops_unstable_minimal.dist
- nucleiparser
- nucleiparser.dist
- openstackclient (python311Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python311Packages.python-openstackclient.dist)
- patroni
- patroni.dist
- polygon-cli
- polygon-cli.dist
- pynitrokey (python312Packages.pynitrokey)
- pynitrokey.dist (python312Packages.pynitrokey.dist)
- pyocd (python312Packages.pyocd)
- pyocd.dist (python312Packages.pyocd.dist)
- python311Packages.aigpy
- python311Packages.aigpy.dist
- python311Packages.aiosomecomfort
- python311Packages.aiosomecomfort.dist
- python311Packages.certbot-dns-ovh
- python311Packages.certbot-dns-ovh.dist
- python311Packages.cliff
- python311Packages.cliff.dist
- python311Packages.dns-lexicon
- python311Packages.dns-lexicon.dist
- python311Packages.fiblary3-fork
- python311Packages.fiblary3-fork.dist
- python311Packages.hacking
- python311Packages.hacking.dist
- python311Packages.insightface
- python311Packages.insightface.dist
- python311Packages.ipython-sql
- python311Packages.ipython-sql.dist
- python311Packages.jupysql
- python311Packages.jupysql.dist
- python311Packages.keystoneauth1
- python311Packages.keystoneauth1.dist
- python311Packages.ldappool
- python311Packages.ldappool.dist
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
- python311Packages.prettytable
- python311Packages.prettytable.dist
- python311Packages.pynitrokey
- python311Packages.pynitrokey.dist
- python311Packages.pynx584
- python311Packages.pynx584.dist
- python311Packages.pyocd
- python311Packages.pyocd-pemicro
- python311Packages.pyocd-pemicro.dist
- python311Packages.pyocd.dist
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
- python311Packages.pyunormalize
- python311Packages.pyunormalize.dist
- python311Packages.softlayer
- python311Packages.softlayer.dist
- python311Packages.spsdk
- python311Packages.spsdk.dist
- python311Packages.stestr
- python311Packages.stestr.dist
- python311Packages.tempest
- python311Packages.tempest.dist
- python311Packages.tern
- python311Packages.tern.dist
- python311Packages.toggl-cli
- python311Packages.toggl-cli.dist
- python311Packages.web3
- python311Packages.web3.dist
- python311Packages.woob
- python311Packages.woob.dist
- python312Packages.aigpy
- python312Packages.aigpy.dist
- python312Packages.aiosomecomfort
- python312Packages.aiosomecomfort.dist
- python312Packages.certbot-dns-ovh
- python312Packages.certbot-dns-ovh.dist
- python312Packages.fiblary3-fork
- python312Packages.fiblary3-fork.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.ipython-sql
- python312Packages.ipython-sql.dist
- python312Packages.ldappool
- python312Packages.ldappool.dist
- python312Packages.prettytable
- python312Packages.prettytable.dist
- python312Packages.pynx584
- python312Packages.pynx584.dist
- python312Packages.pyocd-pemicro
- python312Packages.pyocd-pemicro.dist
- python312Packages.pyunormalize
- python312Packages.pyunormalize.dist
- python312Packages.softlayer
- python312Packages.softlayer.dist
- python312Packages.spsdk
- python312Packages.spsdk.dist
- python312Packages.tern
- python312Packages.tern.dist
- python312Packages.toggl-cli
- python312Packages.toggl-cli.dist
- python312Packages.web3
- python312Packages.web3.dist
- python312Packages.woob
- python312Packages.woob.dist
- quark-engine
- quark-engine.dist
- sigma-cli
- sigma-cli.dist
- skypilot
- skypilot.dist
- slither-analyzer
- slither-analyzer.dist
- sr2t
- sr2t.dist
- tidal-dl
- tidal-dl.dist
- weevely

It doesn't seem that those broken packages are caused by this changset.
