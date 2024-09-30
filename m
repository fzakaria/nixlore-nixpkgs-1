From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtc: 1.7.0 -> 1.7.1
Date: Mon, 30 Sep 2024 12:48:25 +0000
Message-ID: <345465.c2383096261@nixpkgs.nixlore.dev>
In-Reply-To: <345465@nixpkgs.nixlore.dev>
References: <345465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345465#issuecomment-2383096261
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 345465` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- cot
- cot.dist
- linuxKernel.packages.linux_5_4_hardened.virtualbox
- ocamlPackages.ocaml-freestanding
- python311Packages.dtschema
- python311Packages.dtschema.dist
- python311Packages.subunit2sql
- python311Packages.subunit2sql.dist
- python312Packages.cot
- python312Packages.cot.dist
- python312Packages.dtschema
- python312Packages.dtschema.dist

  5 packages failed to build:

- nemu
- python311Packages.libfdt
- quickgui
- quickgui.debug
- quickgui.pubcache

  172 packages built:

- OVMFFull
- OVMFFull.fd
- alpine-make-vm-image
- argononed
- barbicanclient (python311Packages.python-barbicanclient)
- barbicanclient.dist (python311Packages.python-barbicanclient.dist)
- bareboxTools
- cloud-init
- cloud-init.dist
- cloud-utils
- cloud-utils.guest
- colima
- diffoscope
- diffoscope.dist
- diffoscope.man
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- dt-schema
- dt-schema.dist
- dtc
- fwts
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
- lima
- lima-bin
- linuxKernel.packages.linux_5_10.virtualbox
- linuxKernel.packages.linux_5_10_hardened.virtualbox
- linuxKernel.packages.linux_5_15.virtualbox
- linuxKernel.packages.linux_5_15_hardened.virtualbox
- linuxKernel.packages.linux_5_4.virtualbox
- linuxKernel.packages.linux_6_1.virtualbox
- linuxKernel.packages.linux_6_10.virtualbox
- linuxKernel.packages.linux_6_11.virtualbox
- linuxKernel.packages.linux_6_1_hardened.virtualbox
- linuxKernel.packages.linux_6_6.virtualbox
- linuxKernel.packages.linux_hardened.virtualbox (linuxKernel.packages.linux_6_6_hardened.virtualbox)
- linuxKernel.packages.linux_latest_libre.virtualbox
- linuxKernel.packages.linux_libre.virtualbox
- linuxKernel.packages.linux_lqx.virtualbox
- linuxKernel.packages.linux_xanmod.virtualbox
- linuxKernel.packages.linux_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_stable.virtualbox)
- linuxKernel.packages.linux_zen.virtualbox
- lxd-lts
- magnumclient (python311Packages.python-magnumclient)
- magnumclient.dist (python311Packages.python-magnumclient.dist)
- manilaclient (python311Packages.python-manilaclient)
- manilaclient.dist (python311Packages.python-manilaclient.dist)
- mistralclient (python311Packages.python-mistralclient)
- mistralclient.dist (python311Packages.python-mistralclient.dist)
- multipass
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
- python311Packages.swift
- python311Packages.swift.dist
- python311Packages.tempest
- python311Packages.tempest.dist
- python312Packages.guestfs
- python312Packages.guestfs.dist
- python312Packages.libfdt
- qemu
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
- qemu_xen_4_17
- qemu_xen_4_17.debug
- qemu_xen_4_17.ga
- qemu_xen_4_18
- qemu_xen_4_18.debug
- qemu_xen_4_18.ga
- qtemu
- quickemu
- restool
- snagboot
- snagboot.dist
- solo5
- solo5.debug
- spike
- sunxi-tools
- ubootQemuX86
- ubootTools
- ubootTools.man
- vagrant
- virtualbox
- virtualbox.modsrc
- virtualboxHardened
- virtualboxHardened.modsrc
- virtualboxHeadless
- virtualboxHeadless.modsrc
- virtualboxKvm
- virtualboxWithExtpack
- virtualboxWithExtpack.modsrc
- vmctl
- zpool-auto-expand-partitions
