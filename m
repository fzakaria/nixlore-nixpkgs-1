From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grub grub_efi devicetree support on aarch64 platform
Date: Sat, 02 Nov 2024 09:11:09 +0000
Message-ID: <348528.c2452929863@nixpkgs.nixlore.dev>
In-Reply-To: <348528@nixpkgs.nixlore.dev>
References: <348528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348528#issuecomment-2452929863
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a similar option `boot.loader.grub.installDeviceTree` to `boot.loader.systemd-boot.installDeviceTree`, this pr will memorize devcietree applied with different overlays per system profile. Not applying the current devicetree to history profiles. Thus allow us to recover the system with old devicetree.
