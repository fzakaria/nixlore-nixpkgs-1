From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GNOME updates 2023-12-16
Date: Tue, 19 Dec 2023 14:27:39 +0000
Message-ID: <274829.c1862861092@nixpkgs.nixlore.dev>
In-Reply-To: <274829@nixpkgs.nixlore.dev>
References: <274829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274829#issuecomment-1862861092
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 274829` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  35 packages failed to build:

- haskellPackages.gi-vte
- haskellPackages.gi-vte.doc
- haskellPackages.termonad
- haskellPackages.termonad.data
- haskellPackages.termonad.doc
- linuxKernel.packages.linux_4_19.virtualbox
- linuxPackages_4_19_hardened.virtualbox (linuxKernel.packages.linux_4_19_hardened.virtualbox)
- linuxKernel.packages.linux_5_10.virtualbox
- linuxPackages_5_10_hardened.virtualbox (linuxKernel.packages.linux_5_10_hardened.virtualbox)
- linuxKernel.packages.linux_5_15.virtualbox
- linuxPackages_5_15_hardened.virtualbox (linuxKernel.packages.linux_5_15_hardened.virtualbox)
- linuxKernel.packages.linux_5_4.virtualbox
- linuxPackages_5_4_hardened.virtualbox (linuxKernel.packages.linux_5_4_hardened.virtualbox)
- linuxPackages.virtualbox (linuxKernel.packages.linux_6_1.virtualbox)
- linuxPackages_hardened.virtualbox (linuxPackages_6_1_hardened.virtualbox)
- linuxKernel.packages.linux_6_5.virtualbox
- linuxPackages_6_5_hardened.virtualbox (linuxKernel.packages.linux_6_5_hardened.virtualbox)
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_6_6.virtualbox)
- linuxPackages_6_6_hardened.virtualbox (linuxKernel.packages.linux_6_6_hardened.virtualbox)
- linuxPackages_latest-libre.virtualbox (linuxKernel.packages.linux_latest_libre.virtualbox)
- linuxPackages-libre.virtualbox (linuxKernel.packages.linux_libre.virtualbox)
- linuxPackages_lqx.virtualbox (linuxKernel.packages.linux_lqx.virtualbox)
- linuxPackages_testing_bcachefs.virtualbox (linuxKernel.packages.linux_testing_bcachefs.virtualbox)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox ,linuxPackages_xanmod_stable.virtualbox)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- termonad
- virtualbox
- virtualbox.modsrc
- virtualboxHardened
- virtualboxHardened.modsrc
- virtualboxHeadless
- virtualboxHeadless.modsrc
- virtualboxWithExtpack
- virtualboxWithExtpack.modsrc

  107 packages built:

- appvm
- blackbox-terminal
- budgie.budgie-control-center
- budgie.budgie-control-center.debug
- budgie.budgie-gsettings-overrides
- cherrytree
- cinnamon.cinnamon-gsettings-overrides
- colima
- cot (python311Packages.cot)
- cot.dist (python311Packages.cot.dist)
- diffoscope
- diffoscope.dist
- diffoscope.man
- geany-with-vte
- germinal
- gnome-builder
- gnome-builder.devdoc
- gnome-console
- gnome.gnome-boxes
- gnome.gnome-color-manager
- gnome.gnome-control-center
- gnome.gnome-control-center.debug
- gnome.gnome-terminal
- gnome.vinagre
- gnomeExtensions.ddterm
- gnomeExtensions.drop-down-terminal
- gtkd
- gtkterm
- guake
- guestfs-tools
- incus
- kermit-terminal
- kermit-terminal.man
- libguestfs
- lima
- lima-bin
- loupe
- lxd
- lxterminal
- mate.mate-terminal
- mkosi-full
- mkosi-full.dist
- mkosi-full.man
- mlterm
- mlterm-wayland
- multipass
- nemiver
- neovim-gtk
- open-watcom-bin
- open-watcom-bin-unwrapped
- orbiton
- out-of-tree
- pantheon-tweaks
- pantheon.elementary-code
- pantheon.elementary-terminal
- phosh
- phosh-mobile-settings
- pods
- python310Packages.cot
- python310Packages.cot.dist
- python310Packages.guestfs
- python310Packages.guestfs.dist
- python311Packages.guestfs
- python311Packages.guestfs.dist
- qemu
- qemu.debug
- qemu.ga
- qemu_full
- qemu_full.debug
- qemu_full.ga
- qemu_kvm
- qemu_kvm.debug
- qemu_kvm.ga
- qtemu
- quickemu
- remmina
- roxterm
- sakura
- solo5
- solo5.debug
- stupidterm
- terminator
- terminator.dist
- termite (termite-unwrapped)
- termite.terminfo (termite-unwrapped.terminfo)
- tijolo
- tilda
- tilix
- timeshift
- timeshift-minimal
- timeshift-unwrapped
- tym
- vagrant
- vala-language-server
- virt-manager
- virt-manager.dist
- virt-viewer
- vte
- vte-gtk4
- vte-gtk4.dev
- vte-gtk4.devdoc
- vte.dev
- vte.devdoc
- xemu
- xemu.debug
- xfce.xfce4-terminal
- xfce.xfce4-terminal.dev

Error logs from `nix-build -A virtualbox`
<pre>
kBuild: Compiling VBoxDTraceCmd - /build/VirtualBox-7.0.12/src/VBox/ExtPacks/VBoxDTrace/onnv/common/ctf/ctf_error.c
kBuild: Compiling VBoxDTraceCmd - /build/VirtualBox-7.0.12/src/VBox/ExtPacks/VBoxDTrace/onnv/common/ctf/ctf_decl.c
kBuild: Compiling VBoxDTraceCmd - /build/VirtualBox-7.0.12/src/VBox/ExtPacks/VBoxDTrace/onnv/common/ctf/ctf_hash.c
kBuild: Compiling VBoxDTraceCmd - /build/VirtualBox-7.0.12/src/VBox/ExtPacks/VBoxDTrace/onnv/common/ctf/ctf_create.c
kBuild: Compiling VBoxDTraceCmd - /build/VirtualBox-7.0.12/src/VBox/ExtPacks/VBoxDTrace/onnv/common/ctf/ctf_labels.c
kBuild: Compiling VBoxDTraceCmd - /build/VirtualBox-7.0.12/src/VBox/ExtPacks/VBoxDTrace/onnv/common/ctf/ctf_lookup.c
kBuild: Compiling VBoxDTraceCmd - /build/VirtualBox-7.0.12/src/VBox/ExtPacks/VBoxDTrace/onnv/common/ctf/ctf_util.c
kBuild: Compiling VBoxDTraceCmd - /build/VirtualBox-7.0.12/src/VBox/ExtPacks/VBoxDTrace/onnv/lib/libctf/common/ctf_subr.c
kBuild: Compiling VBoxDTraceCmd - /build/VirtualBox-7.0.12/src/VBox/ExtPacks/VBoxDTrace/onnv/common/ctf/ctf_open.c
kBuild: Compiling VBoxDTraceCmd - /build/VirtualBox-7.0.12/src/VBox/ExtPacks/VBoxDTrace/onnv/common/ctf/ctf_types.c
kBuild: Compiling VBoxDTraceCmd - /build/VirtualBox-7.0.12/src/VBox/ExtPacks/VBoxDTrace/onnv/lib/libctf/common/ctf_lib.c
kBuild: Compiling VBoxDTraceR0 - /build/VirtualBox-7.0.12/src/VBox/ExtPacks/VBoxDTrace/VBoxDTraceR0A.asm
kBuild: Compiling VBoxDTraceCmd - /build/VirtualBox-7.0.12/src/VBox/ExtPacks/VBoxDTrace/generated/dt_grammar.c
kBuild: Compiling VBoxDxVk - /build/VirtualBox-7.0.12/src/libs/dxvk-native-1.9.2a/VBoxDxVkDeps.cpp
kBuild: Pass - Programs
kBuild: Compiling VBoxDTraceR0 - /build/VirtualBox-7.0.12/src/VBox/ExtPacks/VBoxDTrace/VBoxDTraceR0.cpp
kBuild: Compiling VBoxDTraceCmd - /build/VirtualBox-7.0.12/src/VBox/ExtPacks/VBoxDTrace/generated/dt_lex.c
kBuild: Compiling scm - /build/VirtualBox-7.0.12/src/bldprogs/scmdiff.cpp
kBuild: Compiling scm - /build/VirtualBox-7.0.12/src/bldprogs/scm.cpp
kBuild: Compiling scm - /build/VirtualBox-7.0.12/src/bldprogs/scmrw-kmk.cpp
kBuild: Compiling scm - /build/VirtualBox-7.0.12/src/bldprogs/scmparser.cpp
kBuild: Compiling scm - /build/VirtualBox-7.0.12/src/bldprogs/scmrw.cpp
/build/VirtualBox-7.0.12/src/VBox/Main/src-helper-apps/os2/os2_util.c(36): Error! E1055: Unable to open 'os2.h'
/build/VirtualBox-7.0.12/src/VBox/Main/src-helper-apps/os2/os2_util.c(62): Error! E1022: Missing or misspelled data type near 'USHORT'
/build/VirtualBox-7.0.12/src/VBox/Main/src-helper-apps/os2/os2_util.c(63): Error! E1022: Missing or misspelled data type near 'USHORT'
/build/VirtualBox-7.0.12/src/VBox/Main/src-helper-apps/os2/os2_util.c(64): Error! E1022: Missing or misspelled data type near 'CHAR'
/build/VirtualBox-7.0.12/src/VBox/Main/src-helper-apps/os2/os2_util.c(64): Error! E1011: Symbol 'USHORT' has not been declared
/build/VirtualBox-7.0.12/src/VBox/Main/src-helper-apps/os2/os2_util.c(65): Error! E1098: Maximum struct or union size is 64K
/build/VirtualBox-7.0.12/src/VBox/Main/src-helper-apps/os2/os2_util.c(71): Error! E1009: Expecting ',' but found 'psz'
/build/VirtualBox-7.0.12/src/VBox/Main/src-helper-apps/os2/os2_util.c(71): Error! E1116: An id list not allowed except for function definition
/build/VirtualBox-7.0.12/src/VBox/Main/src-helper-apps/os2/os2_util.c(72): Error! E1022: Missing or misspelled data type near 'PSZ'
/build/VirtualBox-7.0.12/src/VBox/Main/src-helper-apps/os2/os2_util.c(72): Error! E1009: Expecting ',' but found 'psz'
/build/VirtualBox-7.0.12/src/VBox/Main/src-helper-apps/os2/os2_util.c(72): Error! E1116: An id list not allowed except for function definition
/build/VirtualBox-7.0.12/src/VBox/Main/src-helper-apps/os2/os2_util.c(78): Error! E1022: Missing or misspelled data type near 'HFILE'
/build/VirtualBox-7.0.12/src/VBox/Main/src-helper-apps/os2/os2_util.c(79): Error! E1022: Missing or misspelled data type near 'HFILE'
/build/VirtualBox-7.0.12/src/VBox/Main/src-helper-apps/os2/os2_util.c(80): Error! E1022: Missing or misspelled data type near 'BOOL'
/build/VirtualBox-7.0.12/src/VBox/Main/src-helper-apps/os2/os2_util.c(80): Error! E1011: Symbol 'FALSE' has not been declared
/build/VirtualBox-7.0.12/src/VBox/Main/src-helper-apps/os2/os2_util.c(80): Error! E1054: Expression must be constant
/build/VirtualBox-7.0.12/src/VBox/Main/src-helper-apps/os2/os2_util.c(81): Error! E1022: Missing or misspelled data type near 'USHORT'
/build/VirtualBox-7.0.12/src/VBox/Main/src-helper-apps/os2/os2_util.c(88): Error! E1009: Expecting ',' but found 'psz'
/build/VirtualBox-7.0.12/src/VBox/Main/src-helper-apps/os2/os2_util.c(91): Error! E1011: Symbol 'psz' has not been declared
/build/VirtualBox-7.0.12/src/VBox/Main/src-helper-apps/os2/os2_util.c(91): Error! E1045: Subscript on non-array
/build/VirtualBox-7.0.12/src/VBox/Main/src-helper-apps/os2/os2_util.c(112): Error! E1147: Too many errors: compilation aborted
The failing command:
@kmk_builtin_redirect -E 'PATH=/nix/store/9fvz3fil2rj3w7bb1z38jagphwci3piy-open-watcom-bin-1.9/binl:/nix/store/9fvz3fil2rj3w7bb1z38jagphwci3piy-o>
kBuild: Compiling os2_util - /build/VirtualBox-7.0.12/src/VBox/Main/src-helper-apps/os2/os2_util.c
kmk: *** [/build/VirtualBox-7.0.12/kBuild/footer-pass2-compiling-targets.kmk:272: /build/VirtualBox-7.0.12/out/linux.amd64/release/obj/os2_util/o>
kmk: *** Waiting for unfinished jobs....
kBuild: Compiling scm - /build/VirtualBox-7.0.12/src/bldprogs/scmstream.cpp
kBuild: Compiling scm - /build/VirtualBox-7.0.12/src/bldprogs/scmsubversion.cpp
kBuild: Compiling VBoxDTraceR0 - /build/VirtualBox-7.0.12/src/VBox/ExtPacks/VBoxDTrace/onnv/uts/common/dtrace/dtrace.c
kmk: *** Exiting with status 2
</pre>

termonad and gi-vte are broken on master too
virtualbox fail seems related, it builds on master and before this PR

----

Edit(bobby285271): actually... these failures really look unrelated, let's trigger ofborg
@ofborg build virtualbox
@ofborg build loupe loupe.passthru.tests vte vte.passthru.tests
