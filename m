From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capstone: 5.0.1 -> 5.0.3
Date: Wed, 25 Sep 2024 05:44:52 +0000
Message-ID: <334145.c2373076307@nixpkgs.nixlore.dev>
In-Reply-To: <334145@nixpkgs.nixlore.dev>
References: <334145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334145#issuecomment-2373076307
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 334145` at dd8a9f64 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  :fast_forward: 23 packages marked as broken and skipped:

- OVMFFull
- OVMFFull.fd
- adenum
- collectd
- cot
- cutter
- cutterPlugins.rz-ghidra
- edl
- gef
- librenms
- nemu
- perl536Packages.SysVirt
- perl536Packages.SysVirt.devdoc
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- pwndbg
- python311Packages.subunit2sql
- python312Packages.cot
- qemu_xen
- qemu_xen_4_17
- qemu_xen_4_18
- qemu_xen_4_19
- virt-manager-qt

  :x: 43 packages failed to build:

- apkleaks
- glanceclient <https://gist.github.com/natsukium/c4444f195a9d9feb9b9b8167851c134d> (python311Packages.python-glanceclient)
- jadx <https://gist.github.com/natsukium/281d6bd255ff9708290257c7bebf319f>
- magnumclient (python311Packages.python-magnumclient)
- manilaclient (python311Packages.python-manilaclient)
- mistralclient (python311Packages.python-mistralclient)
- openstackclient-full
- pwntools (python312Packages.pwntools)
- python311Packages.angr
- python311Packages.angrcli
- python311Packages.angrop
- python311Packages.capstone <https://gist.github.com/natsukium/8299442acc574f74344ffcb28341343f>
- python311Packages.karton-autoit-ripper
- python311Packages.karton-config-extractor
- python311Packages.malduck
- python311Packages.os-client-config
- python311Packages.oslo-log <https://gist.github.com/natsukium/fd906dac06955e8f738a05cf52750f53>
- python311Packages.pwndbg
- python311Packages.pwntools
- python311Packages.python-neutronclient
- python311Packages.python-octaviaclient
- troveclient (python311Packages.python-troveclient)
- python311Packages.python-zaqarclient
- zunclient (python311Packages.python-zunclient)
- python311Packages.qiling
- python311Packages.ropgadget
- python311Packages.ropper
- python311Packages.telfhash
- python311Packages.tempest
- python312Packages.angr
- python312Packages.angrcli
- python312Packages.angrop
- python312Packages.capstone <https://gist.github.com/natsukium/964c1ff575004b4c26d8e12aa6c06ce8>
- python312Packages.karton-autoit-ripper
- python312Packages.karton-config-extractor
- python312Packages.malduck
- python312Packages.pwndbg
- python312Packages.qiling
- ropgadget (python312Packages.ropgadget)
- python312Packages.ropper
- python312Packages.telfhash
- tests.trivial-builders.references <https://gist.github.com/natsukium/3b78123e9f9b84b7239991d77599c6cd>
- volatility3

  :white_check_mark: 60 packages built:

- appvm
- barbicanclient (python311Packages.python-barbicanclient)
- bloaty
- capstone
- colima
- darwin.linux-builder
- darwin.linux-builder-x86_64
- diffoscope
- diffoscope.man
- heatclient (python311Packages.python-heatclient)
- ironicclient (python311Packages.python-ironicclient)
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- lima
- lima-bin
- mgmt
- openstackclient (python311Packages.python-openstackclient)
- out-of-tree
- python311Packages.cot
- python311Packages.keystoneauth1
- python311Packages.libvirt
- python311Packages.openstacksdk
- python311Packages.openstacksdk.man
- python311Packages.osc-lib
- python311Packages.oslo-concurrency
- python311Packages.oslo-db
- python311Packages.oslo-serialization
- python311Packages.oslo-utils
- python311Packages.osprofiler
- python311Packages.python-cinderclient
- python311Packages.python-designateclient
- python311Packages.python-keystoneclient
- python311Packages.python-novaclient
- swiftclient (python311Packages.python-swiftclient)
- watcherclient (python311Packages.python-watcherclient)
- python311Packages.r2pipe
- python311Packages.swift
- python312Packages.libvirt
- python312Packages.r2pipe
- qemu
- qemu_full
- qemu_kvm
- qemu_test
- quark-engine
- radare2
- rehex
- rizin
- rizinPlugins.rz-ghidra
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tracy (tracy-x11)
- virt-manager
- virt-viewer
