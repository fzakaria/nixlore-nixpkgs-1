From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: 0.78.0 -> 0.78.1, fix darwin build
Date: Tue, 05 Nov 2024 09:39:52 +0000
Message-ID: <353204.c2456689337@nixpkgs.nixlore.dev>
In-Reply-To: <353204@nixpkgs.nixlore.dev>
References: <353204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353204#issuecomment-2456689337
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 353204`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- cot
- cot.dist
- python312Packages.cot
- python312Packages.cot.dist
- tijolo

  :x: 4 packages failed to build:

- quickgui
- quickgui.debug
- quickgui.pubcache
- vagrant

  :white_check_mark: 112 packages built:

- OVMFFull
- OVMFFull.fd
- alpaca
- appvm
- apx-gui
- blackbox-terminal
- budgie-control-center
- budgie-control-center.debug
- cherrytree
- cinnamon-gsettings-overrides
- colima
- diffoscope
- diffoscope.dist
- diffoscope.man
- envision
- envision-unwrapped
- garble
- geany-with-vte
- germinal
- gnome-boxes
- gnome-builder
- gnome-builder.devdoc
- gnome-color-manager
- gnome-console
- gnome-control-center
- gnome-control-center.debug
- gnome-terminal
- gnomeExtensions.ddterm
- gnomeExtensions.drop-down-terminal
- gtkd
- gtkterm
- guake
- guestfs-tools
- ivyterm
- kata-runtime
- kermit-terminal
- kermit-terminal.man
- libguestfs
- libguestfs-with-appliance
- libguestfs-with-appliance.guestfsd
- libguestfs.guestfsd
- lima
- lima-bin
- lxd-lts
- lxterminal
- mate.mate-terminal
- mlterm
- mlterm-wayland
- multipass
- nemiver
- nemu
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
- ptyxis
- python311Packages.cot
- python311Packages.cot.dist
- python311Packages.guestfs
- python311Packages.guestfs.dist
- python312Packages.guestfs
- python312Packages.guestfs.dist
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
- seabird
- stupidterm
- terminator
- terminator.dist
- termite (termite-unwrapped)
- termite.terminfo (termite-unwrapped.terminfo)
- termonad
- tilda
- tilix
- timeshift
- timeshift-minimal
- timeshift-unwrapped
- tym
- vala-language-server
- virt-manager
- virt-manager.dist
- virt-v2v
- virt-viewer
- vmctl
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

---
### `aarch64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- cot
- cot.dist
- python312Packages.cot
- python312Packages.cot.dist
- tijolo

  :x: 6 packages failed to build:

- garble
- gnome-control-center
- gnome-control-center.debug
- phosh
- phosh-mobile-settings
- vagrant

  :white_check_mark: 98 packages built:

- OVMFFull
- OVMFFull.fd
- alpaca
- appvm
- apx-gui
- blackbox-terminal
- budgie-control-center
- budgie-control-center.debug
- cherrytree
- cinnamon-gsettings-overrides
- colima
- diffoscope
- diffoscope.dist
- diffoscope.man
- envision
- envision-unwrapped
- geany-with-vte
- germinal
- gnome-boxes
- gnome-builder
- gnome-builder.devdoc
- gnome-color-manager
- gnome-console
- gnome-terminal
- gnomeExtensions.ddterm
- gnomeExtensions.drop-down-terminal
- gtkd
- gtkterm
- guake
- ivyterm
- kata-runtime
- kermit-terminal
- kermit-terminal.man
- libguestfs
- libguestfs.guestfsd
- lima
- lima-bin
- lxd-lts
- lxterminal
- mate.mate-terminal
- mlterm
- mlterm-wayland
- nemiver
- nemu
- neovim-gtk
- orbiton
- out-of-tree
- pantheon-tweaks
- pantheon.elementary-code
- pantheon.elementary-terminal
- pods
- ptyxis
- python311Packages.cot
- python311Packages.cot.dist
- python311Packages.guestfs
- python311Packages.guestfs.dist
- python312Packages.guestfs
- python312Packages.guestfs.dist
- qemu
- qemu.ga
- qemu_full
- qemu_full.ga
- qemu_kvm
- qemu_kvm.ga
- qtemu
- quickemu
- remmina
- rkboot
- roxterm
- sakura
- seabird
- stupidterm
- terminator
- terminator.dist
- termite (termite-unwrapped)
- termite.terminfo (termite-unwrapped.terminfo)
- termonad
- tilda
- tilix
- timeshift
- timeshift-minimal
- timeshift-unwrapped
- tym
- vala-language-server
- virt-manager
- virt-manager.dist
- virt-viewer
- vmctl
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

---
### `x86_64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- gnomeExtensions.drop-down-terminal
- tijolo

  :x: 4 packages failed to build:

- appvm
- virt-manager
- virt-manager.dist
- virt-viewer

  :white_check_mark: 21 packages built:

- cherrytree
- geany-with-vte
- germinal
- gnome-console
- gtkd
- ivyterm
- kermit-terminal
- kermit-terminal.man
- mlterm (mlterm-wayland)
- neovim-gtk
- orbiton
- remmina
- seabird
- termite (termite-unwrapped)
- termite.terminfo (termite-unwrapped.terminfo)
- vte
- vte-gtk4
- vte-gtk4.dev
- vte-gtk4.devdoc
- vte.dev
- vte.devdoc

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- gnomeExtensions.drop-down-terminal
- tijolo

  :x: 4 packages failed to build:

- appvm
- virt-manager
- virt-manager.dist
- virt-viewer

  :white_check_mark: 21 packages built:

- cherrytree
- geany-with-vte
- germinal
- gnome-console
- gtkd
- ivyterm
- kermit-terminal
- kermit-terminal.man
- mlterm (mlterm-wayland)
- neovim-gtk
- orbiton
- remmina
- seabird
- termite (termite-unwrapped)
- termite.terminfo (termite-unwrapped.terminfo)
- vte
- vte-gtk4
- vte-gtk4.dev
- vte-gtk4.devdoc
- vte.dev
- vte.devdoc
