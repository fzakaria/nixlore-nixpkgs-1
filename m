From: "bobrippling" <bobrippling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing to boot on Raspberry Pi 3 from nixos-sd-image-24.11pre664135.5e0ca22929f3-aarch64-linux.img.zst
Date: Thu, 15 Aug 2024 16:26:50 +0000
Message-ID: <333865.c2291666274@nixpkgs.nixlore.dev>
In-Reply-To: <333865@nixpkgs.nixlore.dev>
References: <333865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333865#issuecomment-2291666274
X-GitHub-Login: bobrippling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As further data point, I believe the recent u-boot changes also bricked my rpi4 nix install - did you ever see an issue about a flattened device tree?

Interestingly the dtbs are present for an rpi4 already though...
