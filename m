From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing to boot on Raspberry Pi 3 from nixos-sd-image-24.11pre664135.5e0ca22929f3-aarch64-linux.img.zst
Date: Sun, 11 Aug 2024 16:49:02 +0000
Message-ID: <333865.c2282822385@nixpkgs.nixlore.dev>
In-Reply-To: <333865@nixpkgs.nixlore.dev>
References: <333865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333865#issuecomment-2282822385
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected down to u-boot/u-boot@713c9d3f941407221abbf09916e53bb7d8f88783. A fix for NixOS is proposed in #333947, testing would be much appreciated (especially on other hardware).
