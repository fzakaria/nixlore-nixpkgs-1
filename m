From: "bobrippling" <bobrippling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing to boot on Raspberry Pi 3 from nixos-sd-image-24.11pre664135.5e0ca22929f3-aarch64-linux.img.zst
Date: Thu, 22 Aug 2024 17:40:44 +0000
Message-ID: <333865.c2305304330@nixpkgs.nixlore.dev>
In-Reply-To: <333865@nixpkgs.nixlore.dev>
References: <333865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333865#issuecomment-2305304330
X-GitHub-Login: bobrippling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NixOS does not update the firmware by default. However, that should mean that both U-Boot and the DTBs remained untouched.

That matches up with what I found, I guess it must've been the kernel changing, and needing a more recent DTB

> This probably means our kernel is too big, again, and we need to do #174762 again, again.

About this - is there a way to find out if the latest image failed to boot and that u-boot fell back to a backup?
