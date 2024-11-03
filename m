From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: 0.78.0 -> 0.78.1, fix darwin build
Date: Sun, 03 Nov 2024 17:21:06 +0000
Message-ID: <353204.c2453502410@nixpkgs.nixlore.dev>
In-Reply-To: <353204@nixpkgs.nixlore.dev>
References: <353204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353204#issuecomment-2453502410
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

## `nixpkgs-review` result

:fast_forward: 2 packages marked as broken and skipped:

- gnomeExtensions.drop-down-terminal
- tijolo

  14 packages failed to build and already failed to build on hydra master:

- appvm: log was empty
- cherrytree: log was empty
- germinal: log was empty
- gnome-console: log was empty
- gtkd: log was empty
- ivyterm: log was empty
- mlterm: log was empty
- neovim-gtk: log was empty
- orbiton: log was empty
- seabird: log was empty
- termite: log was empty
- virt-manager: log was empty
- virt-viewer: log was empty
- vte-gtk4: log was empty

  7 packages failed to build and are new build failures:

- (mlterm-wayland): log was empty
- (termite-unwrapped): log was empty
- termite.terminfo: log was empty
- (termite-unwrapped.terminfo): log was empty
- virt-manager.dist: log was empty
- vte-gtk4.dev: log was empty
- vte-gtk4.devdoc: log was empty

:white_check_mark: 7 packages built:

- geany-with-vte
- kermit-terminal
- kermit-terminal.man
- remmina
- vte
- vte.dev
- vte.devdoc

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

appvm-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/aqz8yhddxc8vw1livadma5va99srcm12-nixpkgs’ do not contain ‘appvm-aarch64-darwin’ attribute.

cherrytree-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/aqz8yhddxc8vw1livadma5va99srcm12-nixpkgs’ do not contain ‘cherrytree-aarch64-darwin’ attribute.

geany-with-vte-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/aqz8yhddxc8vw1livadma5va99srcm12-nixpkgs’ do not contain ‘geany-with-vte-aarch64-darwin’ attribute.

germinal-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/aqz8yhddxc8vw1livadma5va99srcm12-nixpkgs’ do not contain ‘germinal-aarch64-darwin’ attribute.

gnome-console-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/aqz8yhddxc8vw1livadma5va99srcm12-nixpkgs’ do not contain ‘gnome-console-aarch64-darwin’ attribute.

gtkd-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/aqz8yhddxc8vw1livadma5va99srcm12-nixpkgs’ do not contain ‘gtkd-aarch64-darwin’ attribute.

ivyterm-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/aqz8yhddxc8vw1livadma5va99srcm12-nixpkgs’ do not contain ‘ivyterm-aarch64-darwin’ attribute.

kermit-terminal-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/aqz8yhddxc8vw1livadma5va99srcm12-nixpkgs’ do not contain ‘kermit-terminal-aarch64-darwin’ attribute.

kermit-terminal.man-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/aqz8yhddxc8vw1livadma5va99srcm12-nixpkgs’ do not contain ‘kermit-terminal.man-aarch64-darwin’ attribute.

mlterm-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/aqz8yhddxc8vw1livadma5va99srcm12-nixpkgs’ do not contain ‘mlterm-aarch64-darwin’ attribute.

neovim-gtk-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/aqz8yhddxc8vw1livadma5va99srcm12-nixpkgs’ do not contain ‘neovim-gtk-aarch64-darwin’ attribute.

orbiton-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/aqz8yhddxc8vw1livadma5va99srcm12-nixpkgs’ do not contain ‘orbiton-aarch64-darwin’ attribute.

remmina-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/aqz8yhddxc8vw1livadma5va99srcm12-nixpkgs’ do not contain ‘remmina-aarch64-darwin’ attribute.

seabird-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/aqz8yhddxc8vw1livadma5va99srcm12-nixpkgs’ do not contain ‘seabird-aarch64-darwin’ attribute.

termite-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/aqz8yhddxc8vw1livadma5va99srcm12-nixpkgs’ do not contain ‘termite-aarch64-darwin’ attribute.

termite.terminfo-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/aqz8yhddxc8vw1livadma5va99srcm12-nixpkgs’ do not contain ‘termite.terminfo-aarch64-darwin’ attribute.

virt-manager-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/aqz8yhddxc8vw1livadma5va99srcm12-nixpkgs’ do not contain ‘virt-manager-aarch64-darwin’ attribute.

virt-manager.dist-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/aqz8yhddxc8vw1livadma5va99srcm12-nixpkgs’ do not contain ‘virt-manager.dist-aarch64-darwin’ attribute.

virt-viewer-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/aqz8yhddxc8vw1livadma5va99srcm12-nixpkgs’ do not contain ‘virt-viewer-aarch64-darwin’ attribute.

vte-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/aqz8yhddxc8vw1livadma5va99srcm12-nixpkgs’ do not contain ‘vte-aarch64-darwin’ attribute.

vte-gtk4-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/aqz8yhddxc8vw1livadma5va99srcm12-nixpkgs’ do not contain ‘vte-gtk4-aarch64-darwin’ attribute.

vte-gtk4.dev-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/aqz8yhddxc8vw1livadma5va99srcm12-nixpkgs’ do not contain ‘vte-gtk4.dev-aarch64-darwin’ attribute.

vte-gtk4.devdoc-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/aqz8yhddxc8vw1livadma5va99srcm12-nixpkgs’ do not contain ‘vte-gtk4.devdoc-aarch64-darwin’ attribute.

vte.dev-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/aqz8yhddxc8vw1livadma5va99srcm12-nixpkgs’ do not contain ‘vte.dev-aarch64-darwin’ attribute.

vte.devdoc-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/aqz8yhddxc8vw1livadma5va99srcm12-nixpkgs’ do not contain ‘vte.devdoc-aarch64-darwin’ attribute.
