From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: fix eval
Date: Wed, 28 May 2025 14:16:29 +0000
Message-ID: <411634.r2875297483@nixpkgs.nixlore.dev>
In-Reply-To: <411634@nixpkgs.nixlore.dev>
References: <411634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411634#pullrequestreview-2875297483
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with `( set -ex;  nix-instantiate nixos/release.nix -A tests.breitbandmessung.x86_64-linux; nix-instantiate nixos/release.nix -A tests.brscan5.x86_64-linux; nix-instantiate nixos/release.nix -A tests.consul.x86_64-linux; nix-instantiate nixos/release.nix -A tests.deconz.x86_64-linux; nix-instantiate nixos/release.nix -A tests.discourse.x86_64-linux; nix-instantiate nixos/release.nix -A tests.fanout.x86_64-linux; nix-instantiate nixos/release.nix -A tests.gnome-extensions.x86_64-linux; nix-instantiate nixos/release.nix -A tests.initrd-luks-empty-passphrase.x86_64-linux; nix-instantiate nixos/release.nix -A tests.minecraft-server.x86_64-linux; nix-instantiate nixos/release.nix -A tests.netbox-upgrade.x86_64-linux; nix-instantiate nixos/release.nix -A tests.odoo.x86_64-linux; nix-instantiate nixos/release.nix -A tests.odoo16.x86_64-linux; nix-instantiate nixos/release.nix -A tests.odoo17.x86_64-linux; nix-instantiate nixos/release.nix -A tests.openldap.x86_64-linux; nix-instantiate nixos/release.nix -A tests.outline.x86_64-linux; nix-instantiate nixos/release.nix -A tests.quake3.x86_64-linux; nix-instantiate nixos/release.nix -A tests.sabnzbd.x86_64-linux; nix-instantiate nixos/release.nix -A tests.squid.x86_64-linux; nix-instantiate nixos/release.nix -A tests.systemd-analyze.x86_64-linux; nix-instantiate nixos/release.nix -A tests.systemd-initrd-luks-empty-passphrase.x86_64-linux; nix-instantiate nixos/release.nix -A tests.systemd-initrd-shutdown.x86_64-linux; nix-instantiate nixos/release.nix -A tests.systemd-shutdown.x86_64-linux; nix-instantiate nixos/release.nix -A tests.without-nix.x86_64-linux; )`

The discourse passthru test can be fixed forward, probably in https://github.com/NixOS/nixpkgs/pull/401991

Reviewed-by: roberth <roberth@users.noreply.github.com>
