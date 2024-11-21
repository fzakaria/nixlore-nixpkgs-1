From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 9.1.1 -> 9.1.2
Date: Thu, 21 Nov 2024 08:40:27 +0000
Message-ID: <357770.c2490389378@nixpkgs.nixlore.dev>
In-Reply-To: <357770@nixpkgs.nixlore.dev>
References: <357770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357770#issuecomment-2490389378
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 357770`

---
### `x86_64-linux`

  :fast_forward: 11 packages marked as broken and skipped:

- cot
- cot.dist
- mkosi-full
- mkosi-full.dist
- mkosi-full.man
- ocamlPackages.ocaml-freestanding
- python311Packages.subunit2sql
- python311Packages.subunit2sql.dist
- python312Packages.cot
- python312Packages.cot.dist
- vagrant

  :x: 3 packages failed to build:

- quickgui
- quickgui.debug
- quickgui.pubcache

  :white_check_mark: 134 packages built:

- OVMFFull
- OVMFFull.fd
- alpine-make-vm-image
- barbicanclient (python311Packages.python-barbicanclient)
- barbicanclient.dist (python311Packages.python-barbicanclient.dist)
- cloud-init
- cloud-init.dist
- cloud-utils
- cloud-utils.guest
- colima
- diffoscope
- diffoscope.dist
- diffoscope.man
- garble
- glanceclient (python311Packages.python-glanceclient)
- glanceclient.dist (python311Packages.python-glanceclient.dist)
- gnome-boxes
- guestfs-tools
- heatclient (python311Packages.python-heatclient)
- heatclient.dist (python311Packages.python-heatclient.dist)
- ironicclient (python311Packages.python-ironicclient)
- ironicclient.dist (python311Packages.python-ironicclient.dist)
- kata-runtime
- libguestfs
- libguestfs-with-appliance
- libguestfs-with-appliance.guestfsd
- libguestfs.guestfsd
- lima
- lima-bin
- lxd-lts
- magnumclient (python311Packages.python-magnumclient)
- magnumclient.dist (python311Packages.python-magnumclient.dist)
- manilaclient (python311Packages.python-manilaclient)
- manilaclient.dist (python311Packages.python-manilaclient.dist)
- mistralclient (python311Packages.python-mistralclient)
- mistralclient.dist (python311Packages.python-mistralclient.dist)
- multipass
- nemu
- open-watcom-bin
- open-watcom-bin-unwrapped
- openstackclient (python311Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python311Packages.python-openstackclient.dist)
- out-of-tree
- python311Packages.cot
- python311Packages.cot.dist
- python311Packages.guestfs
- python311Packages.guestfs.dist
- python311Packages.keystoneauth1
- python311Packages.keystoneauth1.dist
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
- python311Packages.oslo-db
- python311Packages.oslo-db.dist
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
- python311Packages.qemu
- python311Packages.qemu.dist
- python311Packages.swift
- python311Packages.swift.dist
- python311Packages.tempest
- python311Packages.tempest.dist
- python312Packages.guestfs
- python312Packages.guestfs.dist
- python312Packages.qemu
- python312Packages.qemu.dist
- qemu
- qemu-python-utils
- qemu-python-utils.dist
- qemu-user
- qemu-user.debug
- qemu-utils
- qemu-utils.debug
- qemu.debug
- qemu.ga
- qemu_full
- qemu_full.debug
- qemu_full.ga
- qemu_kvm
- qemu_kvm.debug
- qemu_kvm.ga
- qemu_test
- qemu_test.debug
- qemu_test.ga
- qemu_xen
- qemu_xen.debug
- qemu_xen.ga
- qtemu
- quickemu
- solo5
- solo5.debug
- virt-v2v
- vmctl
- zpool-auto-expand-partitions
