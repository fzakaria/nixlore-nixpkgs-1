From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 9.2.0 -> 9.2.2
Date: Thu, 27 Feb 2025 08:24:41 +0000
Message-ID: <385474.c2687229030@nixpkgs.nixlore.dev>
In-Reply-To: <385474@nixpkgs.nixlore.dev>
References: <385474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385474#issuecomment-2687229030
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 385474`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- mkosi-full
- mkosi-full.dist
- mkosi-full.man
- python312Packages.subunit2sql
- python312Packages.subunit2sql.dist

  :x: 2 packages failed to build:

- python313Packages.guestfs
- python313Packages.guestfs.dist

  :white_check_mark: 143 packages built:

- OVMFFull
- OVMFFull.fd
- alpine-make-vm-image
- barbicanclient (python312Packages.python-barbicanclient)
- barbicanclient.dist (python312Packages.python-barbicanclient.dist)
- cloud-init
- cloud-init.dist
- cloud-utils
- cloud-utils.guest
- colima
- cot (python312Packages.cot)
- cot.dist (python312Packages.cot.dist)
- diffoscope
- diffoscope.dist
- diffoscope.man
- glanceclient (python312Packages.python-glanceclient)
- glanceclient.dist (python312Packages.python-glanceclient.dist)
- gnome-boxes
- heatclient (python312Packages.python-heatclient)
- heatclient.dist (python312Packages.python-heatclient.dist)
- ironicclient (python312Packages.python-ironicclient)
- ironicclient.dist (python312Packages.python-ironicclient.dist)
- kata-runtime
- libguestfs
- libguestfs.guestfsd
- lima
- lima-bin
- lxd-lts
- magnumclient (python312Packages.python-magnumclient)
- magnumclient.dist (python312Packages.python-magnumclient.dist)
- manilaclient (python312Packages.python-manilaclient)
- manilaclient.dist (python312Packages.python-manilaclient.dist)
- mistralclient (python312Packages.python-mistralclient)
- mistralclient.dist (python312Packages.python-mistralclient.dist)
- multipass
- nemu
- open-watcom-bin
- open-watcom-bin-unwrapped
- openstackclient (python312Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python312Packages.python-openstackclient.dist)
- out-of-tree
- python312Packages.guestfs
- python312Packages.guestfs.dist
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
- python312Packages.qemu
- python312Packages.qemu.dist
- python312Packages.tempest
- python312Packages.tempest.dist
- python313Packages.cot
- python313Packages.cot.dist
- python313Packages.qemu
- python313Packages.qemu.dist
- qemu
- qemu-python-utils
- qemu-python-utils.dist
- qemu-user
- qemu-user.debug
- qemu-utils
- qemu-utils.debug
- qemu-utils.doc
- qemu.debug
- qemu.doc
- qemu.ga
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- qemu_kvm
- qemu_kvm.debug
- qemu_kvm.doc
- qemu_kvm.ga
- qemu_test
- qemu_test.debug
- qemu_test.doc
- qemu_test.ga
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga
- qtemu
- quickemu
- quickgui
- quickgui.debug
- quickgui.pubcache
- solo5
- solo5.debug
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- vagrant
- virt-v2v
- vmctl
- zpool-auto-expand-partitions

---
### `aarch64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- mkosi-full
- mkosi-full.dist
- mkosi-full.man
- python312Packages.subunit2sql
- python312Packages.subunit2sql.dist

  :x: 2 packages failed to build:

- python313Packages.guestfs
- python313Packages.guestfs.dist

  :white_check_mark: 122 packages built:

- OVMFFull
- OVMFFull.fd
- alpine-make-vm-image
- barbicanclient (python312Packages.python-barbicanclient)
- barbicanclient.dist (python312Packages.python-barbicanclient.dist)
- cloud-init
- cloud-init.dist
- cloud-utils
- cloud-utils.guest
- colima
- cot (python312Packages.cot)
- cot.dist (python312Packages.cot.dist)
- glanceclient (python312Packages.python-glanceclient)
- glanceclient.dist (python312Packages.python-glanceclient.dist)
- gnome-boxes
- heatclient (python312Packages.python-heatclient)
- heatclient.dist (python312Packages.python-heatclient.dist)
- ironicclient (python312Packages.python-ironicclient)
- ironicclient.dist (python312Packages.python-ironicclient.dist)
- kata-runtime
- libguestfs
- libguestfs.guestfsd
- lima
- lima-bin
- lxd-lts
- magnumclient (python312Packages.python-magnumclient)
- magnumclient.dist (python312Packages.python-magnumclient.dist)
- manilaclient (python312Packages.python-manilaclient)
- manilaclient.dist (python312Packages.python-manilaclient.dist)
- mistralclient (python312Packages.python-mistralclient)
- mistralclient.dist (python312Packages.python-mistralclient.dist)
- nemu
- openstackclient (python312Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python312Packages.python-openstackclient.dist)
- out-of-tree
- python312Packages.guestfs
- python312Packages.guestfs.dist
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
- python312Packages.qemu
- python312Packages.qemu.dist
- python312Packages.tempest
- python312Packages.tempest.dist
- python313Packages.cot
- python313Packages.cot.dist
- python313Packages.qemu
- python313Packages.qemu.dist
- qemu
- qemu-python-utils
- qemu-python-utils.dist
- qemu-user
- qemu-utils
- qemu-utils.doc
- qemu.doc
- qemu.ga
- qemu_full
- qemu_full.doc
- qemu_full.ga
- qemu_kvm
- qemu_kvm.doc
- qemu_kvm.ga
- qemu_test
- qemu_test.doc
- qemu_test.ga
- qtemu
- quickemu
- rkboot
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- vagrant
- vmctl
- zpool-auto-expand-partitions
