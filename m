From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmidecode: 3.5 -> 3.6
Date: Tue, 30 Apr 2024 23:01:14 +0000
Message-ID: <307696.c2087677330@nixpkgs.nixlore.dev>
In-Reply-To: <307696@nixpkgs.nixlore.dev>
References: <307696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307696#issuecomment-2087677330
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No new failures

Result of `nixpkgs-review pr 307696` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- guestfs-tools
- htcondor
- libvmi

  4 packages failed to build:

- nixops_unstablePlugins.nixops-virtd (nixops_unstablePlugins.nixops-libvirtd)
- nixops_unstablePlugins.nixops-virtd.dist (nixops_unstablePlugins.nixops-libvirtd.dist)
- nixops_unstable_full
- nixops_unstable_full.dist

  53 packages built:

- amazon-ssm-agent
- appvm
- cloud-init
- cloud-init.dist
- collectd
- deepin.dde-daemon
- diffoscope
- diffoscope.dist
- diffoscope.man
- dmidecode
- docker-machine-kvm2
- edac-utils
- fusionInventory
- fwts
- gnome.gnome-boxes
- hw-probe
- libguestfs
- librenms
- libsForQt5.kinfocenter (plasma5Packages.kinfocenter)
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- mgmt
- minikube
- mission-center
- ocsinventory-agent
- ocsinventory-agent.devdoc
- passmark-performancetest
- perl536Packages.SysVirt
- perl536Packages.SysVirt.devdoc
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- python311Packages.guestfs
- python311Packages.guestfs.dist
- python311Packages.libvirt
- python311Packages.libvirt.dist
- python311Packages.py-dmidecode
- python311Packages.py-dmidecode.dist
- python312Packages.guestfs
- python312Packages.guestfs.dist
- python312Packages.py-dmidecode
- python312Packages.py-dmidecode.dist
- resources
- rubyPackages.ruby-libvirt (rubyPackages_3_1.ruby-libvirt)
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_3.ruby-libvirt
- vagrant
- virt-manager
- virt-manager-qt
- virt-manager.dist
- virt-top
- virt-viewer

Result of `nixpkgs-review pr 307696` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- libvmi

  5 packages failed to build:

- htcondor
- nixops_unstablePlugins.nixops-virtd (nixops_unstablePlugins.nixops-libvirtd)
- nixops_unstablePlugins.nixops-virtd.dist (nixops_unstablePlugins.nixops-libvirtd.dist)
- nixops_unstable_full
- nixops_unstable_full.dist

  64 packages built:

- amazon-ssm-agent
- appvm
- asterisk (asterisk-stable ,asterisk_20)
- asterisk-ldap
- asterisk_18 (asterisk-lts)
- asterisk-module-sccp
- cloud-init
- cloud-init.dist
- collectd
- deepin.dde-daemon
- diffoscope
- diffoscope.dist
- diffoscope.man
- dmidecode
- docker-machine-kvm2
- edac-utils
- fusionInventory
- fwts
- gnome.gnome-boxes
- guestfs-tools
- hw-probe
- libguestfs
- librenms
- libsForQt5.kinfocenter (plasma5Packages.kinfocenter)
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- mgmt
- minikube
- mission-center
- multipass
- ocsinventory-agent
- ocsinventory-agent.devdoc
- passmark-performancetest
- perl536Packages.SysVirt
- perl536Packages.SysVirt.devdoc
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- python311Packages.guestfs
- python311Packages.guestfs.dist
- python311Packages.libvirt
- python311Packages.libvirt.dist
- python311Packages.py-dmidecode
- python311Packages.py-dmidecode.dist
- python312Packages.guestfs
- python312Packages.guestfs.dist
- python312Packages.py-dmidecode
- python312Packages.py-dmidecode.dist
- rasdaemon
- rasdaemon.dev
- rasdaemon.inject
- rasdaemon.man
- resources
- rubyPackages.ruby-libvirt (rubyPackages_3_1.ruby-libvirt)
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_3.ruby-libvirt
- vagrant
- virt-manager
- virt-manager-qt
- virt-manager.dist
- virt-top
- virt-viewer
- xsos
