From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: 0.78.0 -> 0.78.1, fix darwin build
Date: Sun, 03 Nov 2024 21:09:25 +0000
Message-ID: <353204.c2453577788@nixpkgs.nixlore.dev>
In-Reply-To: <353204@nixpkgs.nixlore.dev>
References: <353204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353204#issuecomment-2453577788
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

## `nixpkgs-review` result

:fast_forward: 5 packages marked as broken and skipped:

- cot
- cot.dist
- python312Packages.cot
- python312Packages.cot.dist
- tijolo

  1 package failed to build and already failed to build on hydra master:

- quickgui: log was empty

  4 packages failed to build and are new build failures:

- blackbox-terminal: log was empty
- quickgui.debug: log was empty
- quickgui.pubcache: log was empty
- vagrant: log was empty

:white_check_mark: 110 packages built:

- OVMFFull
- OVMFFull.fd
- alpaca
- appvm
- apx-gui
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

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

alpaca-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘alpaca-x86_64-linux’ attribute.

appvm-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘appvm-x86_64-linux’ attribute.

apx-gui-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘apx-gui-x86_64-linux’ attribute.

blackbox-terminal-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘blackbox-terminal-x86_64-linux’ attribute.

budgie-control-center.debug-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘budgie-control-center.debug-x86_64-linux’ attribute.

budgie-control-center-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘budgie-control-center-x86_64-linux’ attribute.

cherrytree-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘cherrytree-x86_64-linux’ attribute.

cinnamon-gsettings-overrides-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘cinnamon-gsettings-overrides-x86_64-linux’ attribute.

colima-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘colima-x86_64-linux’ attribute.

diffoscope.dist-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘diffoscope.dist-x86_64-linux’ attribute.

diffoscope.man-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘diffoscope.man-x86_64-linux’ attribute.

diffoscope-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘diffoscope-x86_64-linux’ attribute.

envision-unwrapped-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘envision-unwrapped-x86_64-linux’ attribute.

envision-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘envision-x86_64-linux’ attribute.

geany-with-vte-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘geany-with-vte-x86_64-linux’ attribute.

germinal-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘germinal-x86_64-linux’ attribute.

gnome-boxes-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘gnome-boxes-x86_64-linux’ attribute.

gnome-builder.devdoc-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘gnome-builder.devdoc-x86_64-linux’ attribute.

gnome-builder-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘gnome-builder-x86_64-linux’ attribute.

gnome-color-manager-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘gnome-color-manager-x86_64-linux’ attribute.

gnome-console-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘gnome-console-x86_64-linux’ attribute.

gnome-control-center.debug-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘gnome-control-center.debug-x86_64-linux’ attribute.

gnome-control-center-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘gnome-control-center-x86_64-linux’ attribute.

gnomeExtensions.ddterm-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘gnomeExtensions.ddterm-x86_64-linux’ attribute.

gnomeExtensions.drop-down-terminal-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘gnomeExtensions.drop-down-terminal-x86_64-linux’ attribute.

gnome-terminal-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘gnome-terminal-x86_64-linux’ attribute.

gtkd-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘gtkd-x86_64-linux’ attribute.

gtkterm-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘gtkterm-x86_64-linux’ attribute.

guake-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘guake-x86_64-linux’ attribute.

guestfs-tools-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘guestfs-tools-x86_64-linux’ attribute.

ivyterm-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘ivyterm-x86_64-linux’ attribute.

kata-runtime-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘kata-runtime-x86_64-linux’ attribute.

kermit-terminal.man-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘kermit-terminal.man-x86_64-linux’ attribute.

kermit-terminal-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘kermit-terminal-x86_64-linux’ attribute.

libguestfs.guestfsd-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘libguestfs.guestfsd-x86_64-linux’ attribute.

libguestfs-with-appliance.guestfsd-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘libguestfs-with-appliance.guestfsd-x86_64-linux’ attribute.

libguestfs-with-appliance-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘libguestfs-with-appliance-x86_64-linux’ attribute.

libguestfs-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘libguestfs-x86_64-linux’ attribute.

lima-bin-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘lima-bin-x86_64-linux’ attribute.

lima-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘lima-x86_64-linux’ attribute.

lxd-lts-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘lxd-lts-x86_64-linux’ attribute.

lxterminal-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘lxterminal-x86_64-linux’ attribute.

mate.mate-terminal-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘mate.mate-terminal-x86_64-linux’ attribute.

mlterm-wayland-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘mlterm-wayland-x86_64-linux’ attribute.

mlterm-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘mlterm-x86_64-linux’ attribute.

multipass-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘multipass-x86_64-linux’ attribute.

nemiver-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘nemiver-x86_64-linux’ attribute.

nemu-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘nemu-x86_64-linux’ attribute.

neovim-gtk-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘neovim-gtk-x86_64-linux’ attribute.

open-watcom-bin-unwrapped-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘open-watcom-bin-unwrapped-x86_64-linux’ attribute.

open-watcom-bin-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘open-watcom-bin-x86_64-linux’ attribute.

orbiton-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘orbiton-x86_64-linux’ attribute.

out-of-tree-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘out-of-tree-x86_64-linux’ attribute.

OVMFFull.fd-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘OVMFFull.fd-x86_64-linux’ attribute.

OVMFFull-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘OVMFFull-x86_64-linux’ attribute.

pantheon.elementary-code-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘pantheon.elementary-code-x86_64-linux’ attribute.

pantheon.elementary-terminal-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘pantheon.elementary-terminal-x86_64-linux’ attribute.

pantheon-tweaks-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘pantheon-tweaks-x86_64-linux’ attribute.

phosh-mobile-settings-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘phosh-mobile-settings-x86_64-linux’ attribute.

phosh-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘phosh-x86_64-linux’ attribute.

pods-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘pods-x86_64-linux’ attribute.

ptyxis-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘ptyxis-x86_64-linux’ attribute.

python311Packages.cot.dist-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘python311Packages.cot.dist-x86_64-linux’ attribute.

python311Packages.cot-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘python311Packages.cot-x86_64-linux’ attribute.

python311Packages.guestfs.dist-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘python311Packages.guestfs.dist-x86_64-linux’ attribute.

python311Packages.guestfs-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘python311Packages.guestfs-x86_64-linux’ attribute.

python312Packages.guestfs.dist-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘python312Packages.guestfs.dist-x86_64-linux’ attribute.

python312Packages.guestfs-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘python312Packages.guestfs-x86_64-linux’ attribute.

qemu.debug-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘qemu.debug-x86_64-linux’ attribute.

qemu_full.debug-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘qemu_full.debug-x86_64-linux’ attribute.

qemu_full.ga-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘qemu_full.ga-x86_64-linux’ attribute.

qemu_full-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘qemu_full-x86_64-linux’ attribute.

qemu.ga-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘qemu.ga-x86_64-linux’ attribute.

qemu_kvm.debug-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘qemu_kvm.debug-x86_64-linux’ attribute.

qemu_kvm.ga-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘qemu_kvm.ga-x86_64-linux’ attribute.

qemu_kvm-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘qemu_kvm-x86_64-linux’ attribute.

qemu-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘qemu-x86_64-linux’ attribute.

qtemu-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘qtemu-x86_64-linux’ attribute.

quickemu-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘quickemu-x86_64-linux’ attribute.

quickgui.debug-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘quickgui.debug-x86_64-linux’ attribute.

quickgui.pubcache-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘quickgui.pubcache-x86_64-linux’ attribute.

quickgui-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘quickgui-x86_64-linux’ attribute.

remmina-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘remmina-x86_64-linux’ attribute.

roxterm-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘roxterm-x86_64-linux’ attribute.

sakura-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘sakura-x86_64-linux’ attribute.

seabird-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘seabird-x86_64-linux’ attribute.

stupidterm-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘stupidterm-x86_64-linux’ attribute.

terminator.dist-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘terminator.dist-x86_64-linux’ attribute.

terminator-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘terminator-x86_64-linux’ attribute.

termite.terminfo-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘termite.terminfo-x86_64-linux’ attribute.

termite-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘termite-x86_64-linux’ attribute.

termonad-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘termonad-x86_64-linux’ attribute.

tilda-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘tilda-x86_64-linux’ attribute.

tilix-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘tilix-x86_64-linux’ attribute.

timeshift-minimal-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘timeshift-minimal-x86_64-linux’ attribute.

timeshift-unwrapped-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘timeshift-unwrapped-x86_64-linux’ attribute.

timeshift-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘timeshift-x86_64-linux’ attribute.

tym-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘tym-x86_64-linux’ attribute.

vagrant-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘vagrant-x86_64-linux’ attribute.

vala-language-server-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘vala-language-server-x86_64-linux’ attribute.

virt-manager.dist-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘virt-manager.dist-x86_64-linux’ attribute.

virt-manager-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘virt-manager-x86_64-linux’ attribute.

virt-v2v-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘virt-v2v-x86_64-linux’ attribute.

virt-viewer-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘virt-viewer-x86_64-linux’ attribute.

vmctl-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘vmctl-x86_64-linux’ attribute.

vte.devdoc-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘vte.devdoc-x86_64-linux’ attribute.

vte.dev-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘vte.dev-x86_64-linux’ attribute.

vte-gtk4.devdoc-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘vte-gtk4.devdoc-x86_64-linux’ attribute.

vte-gtk4.dev-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘vte-gtk4.dev-x86_64-linux’ attribute.

vte-gtk4-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘vte-gtk4-x86_64-linux’ attribute.

vte-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘vte-x86_64-linux’ attribute.

xemu.debug-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘xemu.debug-x86_64-linux’ attribute.

xemu-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘xemu-x86_64-linux’ attribute.

xfce.xfce4-terminal.dev-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘xfce.xfce4-terminal.dev-x86_64-linux’ attribute.

xfce.xfce4-terminal-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/lxjw80skxhs0nck5ciwg70b820f99zk1-nixpkgs’ do not contain ‘xfce.xfce4-terminal-x86_64-linux’ attribute.
