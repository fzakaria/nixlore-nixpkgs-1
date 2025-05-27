From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: handleTest -> runTest, batch 1
Date: Tue, 27 May 2025 19:49:56 +0000
Message-ID: <410569.c2913813424@nixpkgs.nixlore.dev>
In-Reply-To: <410569@nixpkgs.nixlore.dev>
References: <410569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410569#issuecomment-2913813424
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We lost the following jobs on nixos-unstable. https://hydra.nixos.org/eval/1815634#tabs-removed

[nixos.tests.breitbandmessung.x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.breitbandmessung.x86_64-linux) 	x86_64-linux
[nixos.tests.brscan5.x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.brscan5.x86_64-linux) 	x86_64-linux
[nixos.tests.consul.aarch64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.consul.aarch64-linux) 	aarch64-linux
[nixos.tests.consul.x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.consul.x86_64-linux) 	x86_64-linux
[nixos.tests.deconz.x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.deconz.x86_64-linux) 	x86_64-linux
[nixos.tests.discourse.aarch64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.discourse.aarch64-linux) 	aarch64-linux
[nixos.tests.discourse.x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.discourse.x86_64-linux) 	x86_64-linux
[nixos.tests.fanout.aarch64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.fanout.aarch64-linux) 	aarch64-linux
[nixos.tests.fanout.x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.fanout.x86_64-linux) 	x86_64-linux
[nixos.tests.gnome-extensions.aarch64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.gnome-extensions.aarch64-linux) 	aarch64-linux
[nixos.tests.gnome-extensions.x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.gnome-extensions.x86_64-linux) 	x86_64-linux
[nixos.tests.initrd-luks-empty-passphrase.aarch64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.initrd-luks-empty-passphrase.aarch64-linux) 	aarch64-linux
[nixos.tests.initrd-luks-empty-passphrase.x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.initrd-luks-empty-passphrase.x86_64-linux) 	x86_64-linux
[nixos.tests.minecraft-server.aarch64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.minecraft-server.aarch64-linux) 	aarch64-linux
[nixos.tests.minecraft-server.x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.minecraft-server.x86_64-linux) 	x86_64-linux
[nixos.tests.netbox-upgrade.aarch64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.netbox-upgrade.aarch64-linux) 	aarch64-linux
[nixos.tests.netbox-upgrade.x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.netbox-upgrade.x86_64-linux) 	x86_64-linux
[nixos.tests.odoo.aarch64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.odoo.aarch64-linux) 	aarch64-linux
[nixos.tests.odoo.x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.odoo.x86_64-linux) 	x86_64-linux
[nixos.tests.odoo16.aarch64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.odoo16.aarch64-linux) 	aarch64-linux
[nixos.tests.odoo16.x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.odoo16.x86_64-linux) 	x86_64-linux
[nixos.tests.odoo17.aarch64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.odoo17.aarch64-linux) 	aarch64-linux
[nixos.tests.odoo17.x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.odoo17.x86_64-linux) 	x86_64-linux
[nixos.tests.openldap.aarch64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.openldap.aarch64-linux) 	aarch64-linux
[nixos.tests.openldap.x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.openldap.x86_64-linux) 	x86_64-linux
[nixos.tests.outline.aarch64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.outline.aarch64-linux) 	aarch64-linux
[nixos.tests.outline.x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.outline.x86_64-linux) 	x86_64-linux
[nixos.tests.quake3.aarch64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.quake3.aarch64-linux) 	aarch64-linux
[nixos.tests.quake3.x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.quake3.x86_64-linux) 	x86_64-linux
[nixos.tests.sabnzbd.aarch64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.sabnzbd.aarch64-linux) 	aarch64-linux
[nixos.tests.sabnzbd.x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.sabnzbd.x86_64-linux) 	x86_64-linux
[nixos.tests.squid.aarch64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.squid.aarch64-linux) 	aarch64-linux
[nixos.tests.squid.x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.squid.x86_64-linux) 	x86_64-linux
[nixos.tests.systemd-analyze.aarch64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.systemd-analyze.aarch64-linux) 	aarch64-linux
[nixos.tests.systemd-analyze.x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.systemd-analyze.x86_64-linux) 	x86_64-linux
[nixos.tests.systemd-initrd-luks-empty-passphrase.aarch64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.systemd-initrd-luks-empty-passphrase.aarch64-linux) 	aarch64-linux
[nixos.tests.systemd-initrd-luks-empty-passphrase.x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.systemd-initrd-luks-empty-passphrase.x86_64-linux) 	x86_64-linux
[nixos.tests.systemd-initrd-shutdown.aarch64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.systemd-initrd-shutdown.aarch64-linux) 	aarch64-linux
[nixos.tests.systemd-initrd-shutdown.x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.systemd-initrd-shutdown.x86_64-linux) 	x86_64-linux
[nixos.tests.systemd-shutdown.aarch64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.systemd-shutdown.aarch64-linux) 	aarch64-linux
[nixos.tests.systemd-shutdown.x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.systemd-shutdown.x86_64-linux) 	x86_64-linux
[nixos.tests.without-nix.aarch64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.without-nix.aarch64-linux) 	aarch64-linux
[nixos.tests.without-nix.x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.without-nix.x86_64-linux) 	x86_64-linux
