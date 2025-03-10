From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnu-efi: 3.0.18 -> 4.0.0, adopt, modernise; gnu-efi_3: init at 3.0.19
Date: Mon, 10 Mar 2025 19:57:58 +0000
Message-ID: <388761.c2711681657@nixpkgs.nixlore.dev>
In-Reply-To: <388761@nixpkgs.nixlore.dev>
References: <388761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388761#issuecomment-2711681657
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 388761`

Logs: https://github.com/lzcunt/nixpkgs-review-gha/actions/runs/13771084773

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- libsForQt5.discover
- plasma5Packages.discover
- qubes-core-vchan-xen

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 4 packages failed to build:

- htcondor
- lanzaboote-tool
- python313Packages.guestfs
- python313Packages.guestfs.dist

  :white_check_mark: 102 packages built:

- appvm
- bootiso
- collectd
- diffoscope
- diffoscope.dist
- diffoscope.man
- distrobuilder
- docker-machine-kvm2
- efitools
- fdroidserver
- fdroidserver.dist
- fwupd
- fwupd-efi
- fwupd.debug
- fwupd.dev
- fwupd.devdoc
- fwupd.installedTests
- fwupd.lib
- fwupd.man
- gnome-boxes
- gnome-firmware
- gnome-software
- gnu-efi
- ipxe
- kdePackages.discover
- kdePackages.discover.debug
- kdePackages.discover.dev
- kdePackages.discover.devtools
- libguestfs
- libguestfs.guestfsd
- librenms
- libsForQt5.kinfocenter (plasma5Packages.kinfocenter)
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- libvmi
- libvmi.dev
- libvmi.lib
- mgmt
- minikube
- multipass
- nixpkgs-manual
- pantheon.elementary-greeter
- pantheon.elementary-onboarding
- pantheon.elementary-settings-daemon
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-quick-settings
- pantheon.wingpanel-with-indicators
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- perl540Packages.SysVirt
- perl540Packages.SysVirt.devdoc
- podman-bootc
- prometheus-libvirt-exporter
- python312Packages.guestfs
- python312Packages.guestfs.dist
- python312Packages.libvirt
- python312Packages.libvirt.dist
- xen (python312Packages.xen)
- xen.boot (python312Packages.xen.boot)
- xen.dev (python312Packages.xen.dev)
- xen.doc (python312Packages.xen.doc)
- xen.man (python312Packages.xen.man)
- python313Packages.libvirt
- python313Packages.libvirt.dist
- python313Packages.xen
- python313Packages.xen.boot
- python313Packages.xen.dev
- python313Packages.xen.doc
- python313Packages.xen.man
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga
- refind
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- sbsigntool
- solo5
- solo5.debug
- syslinux
- unetbootin
- vagrant
- virt-manager
- virt-manager-qt
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist
- wimlib
- woeusb
- xen-guest-agent

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- libsForQt5.discover
- plasma5Packages.discover

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- ipxe

  :white_check_mark: 31 packages built:

- efitools
- fwupd
- fwupd-efi
- fwupd.debug
- fwupd.dev
- fwupd.devdoc
- fwupd.installedTests
- fwupd.lib
- fwupd.man
- gnome-firmware
- gnu-efi
- kdePackages.discover
- kdePackages.discover.debug
- kdePackages.discover.dev
- kdePackages.discover.devtools
- libsForQt5.kinfocenter (plasma5Packages.kinfocenter)
- nixpkgs-manual
- pantheon.elementary-greeter
- pantheon.elementary-onboarding
- pantheon.elementary-settings-daemon
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-quick-settings
- pantheon.wingpanel-with-indicators
- refind
- sbsigntool

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- nixpkgs-manual

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- nixpkgs-manual
