From: "niggowai" <niggowai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tabby: add support for vulkan
Date: Tue, 25 Mar 2025 21:12:50 +0000
Message-ID: <393202.c2752561029@nixpkgs.nixlore.dev>
In-Reply-To: <393202@nixpkgs.nixlore.dev>
References: <393202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393202#issuecomment-2752561029
X-GitHub-Login: niggowai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :fast_forward: 10 packages marked as broken and skipped:

- libsForQt5.discover
- linuxKernel.packages.linux_5_10.xone
- linuxKernel.packages.linux_5_10_hardened.xone
- linuxKernel.packages.linux_5_4.xone
- linuxKernel.packages.linux_5_4_hardened.xone
- python312Packages.parsedmarc
- python312Packages.parsedmarc.dist
- python313Packages.parsedmarc
- python313Packages.parsedmarc.dist
- qubes-core-vchan-xen

  :fast_forward: 1 package blacklisted:

- nixos-install-tools

  :x: 6 packages failed to build:

- auto-cpufreq
- auto-cpufreq.dist
- htcondor
- plasticity
- python313Packages.guestfs
- python313Packages.guestfs.dist

  :white_check_mark: 250 packages built:

- appvm
- aws-sam-cli
- aws-sam-cli.dist
- azure-functions-core-tools
- bdf2sfd
- buildkit
- cables
- checkov
- checkov.dist
- cnspec
- collectd
- coppwr
- cunicu
- das
- das.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
- discord
- discord-canary
- discord-development
- discord-ptb
- docker-machine-kvm2
- easyeffects
- easyeffects.debug
- fdroidserver
- fdroidserver.dist
- forgejo
- forgejo.data
- fwupd
- fwupd.debug
- fwupd.dev
- fwupd.devdoc
- fwupd.installedTests
- fwupd.lib
- fwupd.man
- glab
- gnome-boxes
- gnome-firmware
- gnome-software
- gnomeExtensions.easyeffects-preset-selector
- go-ethereum
- go-ethereum.clef
- go-ethereum.geth
- guestfs-tools
- halloy
- hurl
- iio-hyprland
- ipxe
- kargo
- kdePackages.discover
- kdePackages.discover.debug
- kdePackages.discover.dev
- kdePackages.discover.devtools
- kics
- kubedb-cli
- libguestfs
- libguestfs-with-appliance
- libguestfs-with-appliance.guestfsd
- libguestfs.guestfsd
- libnats-c
- libnats-c.debug
- libnats-c.dev
- librenms
- libsForQt5.kinfocenter
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- libvmi
- libvmi.dev
- libvmi.lib
- linuxKernel.packages.linux_5_15.xone
- linuxKernel.packages.linux_5_15_hardened.xone
- linuxKernel.packages.linux_6_1.xone
- linuxKernel.packages.linux_6_12.xone
- linuxKernel.packages.linux_hardened.xone (linuxKernel.packages.linux_6_12_hardened.xone)
- linuxKernel.packages.linux_6_13.xone
- linuxKernel.packages.linux_6_13_hardened.xone
- linuxKernel.packages.linux_6_14.xone
- linuxKernel.packages.linux_6_1_hardened.xone
- linuxKernel.packages.linux_6_6.xone
- linuxKernel.packages.linux_6_6_hardened.xone
- linuxKernel.packages.linux_ham.xone
- linuxKernel.packages.linux_latest_libre.xone
- linuxKernel.packages.linux_libre.xone
- linuxKernel.packages.linux_lqx.xone
- linuxKernel.packages.linux_xanmod.xone
- linuxKernel.packages.linux_xanmod_latest.xone (linuxKernel.packages.linux_xanmod_stable.xone)
- linuxKernel.packages.linux_zen.xone
- local-ai
- lsp-plugins
- lsp-plugins.dev
- lsp-plugins.doc
- mani
- meilisearch
- mgmt
- minikube
- mistral-rs
- multipass
- nerdctl
- netscanner
- ocamlPackages.ocaml_libvirt
- onagre
- open-webui
- open-webui.dist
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
- parsedmarc
- parsedmarc.dist
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- perl540Packages.SysVirt
- perl540Packages.SysVirt.devdoc
- podman-bootc
- pop-launcher
- pretalx
- pretalx.dist
- pretalx.static
- prometheus-libvirt-exporter
- protoc-gen-go
- prowler
- prowler.dist
- pulseeffects-legacy
- python312Packages.boto3-stubs
- python312Packages.boto3-stubs.dist
- python312Packages.botocore-stubs
- python312Packages.botocore-stubs.dist
- python312Packages.checkdmarc
- python312Packages.checkdmarc.dist
- python312Packages.cyclopts
- python312Packages.cyclopts.dist
- python312Packages.dash
- python312Packages.dash-bootstrap-components
- python312Packages.dash-bootstrap-components.dist
- python312Packages.dash-bootstrap-templates
- python312Packages.dash-bootstrap-templates.dist
- python312Packages.dash.dist
- python312Packages.extract-msg
- python312Packages.extract-msg.dist
- python312Packages.guestfs
- python312Packages.guestfs.dist
- python312Packages.libvirt
- python312Packages.libvirt.dist
- python312Packages.meshtastic
- python312Packages.meshtastic.dist
- python312Packages.mypy-boto3-iotwireless
- python312Packages.mypy-boto3-iotwireless.dist
- python312Packages.mypy-boto3-ssm
- python312Packages.mypy-boto3-ssm.dist
- python312Packages.publicsuffixlist
- python312Packages.publicsuffixlist.dist
- python312Packages.types-aiobotocore
- python312Packages.types-aiobotocore.dist
- python312Packages.unrardll
- python312Packages.unrardll.dist
- xen (python312Packages.xen)
- xen.boot (python312Packages.xen.boot)
- xen.dev (python312Packages.xen.dev)
- xen.doc (python312Packages.xen.doc)
- xen.man (python312Packages.xen.man)
- python313Packages.boto3-stubs
- python313Packages.boto3-stubs.dist
- python313Packages.botocore-stubs
- python313Packages.botocore-stubs.dist
- python313Packages.checkdmarc
- python313Packages.checkdmarc.dist
- python313Packages.cyclopts
- python313Packages.cyclopts.dist
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-components.dist
- python313Packages.dash-bootstrap-templates
- python313Packages.dash-bootstrap-templates.dist
- python313Packages.dash.dist
- python313Packages.extract-msg
- python313Packages.extract-msg.dist
- python313Packages.libvirt
- python313Packages.libvirt.dist
- python313Packages.meshtastic
- python313Packages.meshtastic.dist
- python313Packages.mypy-boto3-iotwireless
- python313Packages.mypy-boto3-iotwireless.dist
- python313Packages.mypy-boto3-ssm
- python313Packages.mypy-boto3-ssm.dist
- python313Packages.publicsuffixlist
- python313Packages.publicsuffixlist.dist
- python313Packages.types-aiobotocore
- python313Packages.types-aiobotocore.dist
- python313Packages.unrardll
- python313Packages.unrardll.dist
- python313Packages.xen
- python313Packages.xen.boot
- python313Packages.xen.dev
- python313Packages.xen.doc
- python313Packages.xen.man
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga
- rar2fs
- rarcrack
- rubyPackages.ruby-libvirt
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- sabnzbd
- secretscanner
- stevenblack-blocklist
- stevenblack-blocklist.ads
- stevenblack-blocklist.fakenews
- stevenblack-blocklist.gambling
- stevenblack-blocklist.porn
- stevenblack-blocklist.social
- tabby
- terraform-providers.datadog
- terraform-providers.huaweicloud
- terraform-providers.migadu
- terraform-providers.vultr
- terragrunt
- trustymail
- trustymail.dist
- unrar
- unrar.dev
- vagrant
- vimPlugins.blink-cmp
- vimPlugins.blink-emoji-nvim
- vimPlugins.blink-nerdfont-nvim
- vimPlugins.hurl
- virt-manager
- virt-manager-qt
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist
- watchmate
- wprs
- xen-guest-agent
- zoraxy
