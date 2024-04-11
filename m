From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uboot: 2024.01 -> 2024.04
Date: Thu, 11 Apr 2024 07:13:24 +0000
Message-ID: <302138.rc1560532754@nixpkgs.nixlore.dev>
In-Reply-To: <302138.rc1560349377@nixpkgs.nixlore.dev>
References: <302138@nixpkgs.nixlore.dev> <302138.rc1560349377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302138#discussion_r1560532754
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -607,6 +607,14 @@ in {
>      filesToInstall = ["u-boot-sunxi-with-spl.bin"];
>    };
>  
> +  ubootTuringRK1RK3588 = buildUBoot {

I oriented myself on how `roc-pc-rk3399_defconfig` comes up with its name, but it's indeed a bit verbose. I changed it to `ubootTuringRK1` (without the `Pi` prefix) - it seems that's what we did for all `ubootRock*` too.

It's called "Turing [Machines] RK1" in various places throughout the kernel. The "Pi" name seems to be used for the carrier board (as it can also hold CM4s).
