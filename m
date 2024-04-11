From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uboot: 2024.01 -> 2024.04
Date: Thu, 11 Apr 2024 02:13:15 +0000
Message-ID: <302138.rc1560349377@nixpkgs.nixlore.dev>
In-Reply-To: <302138.patch.35085ab73009@nixpkgs.nixlore.dev>
References: <302138@nixpkgs.nixlore.dev> <302138.patch.35085ab73009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302138#discussion_r1560349377
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -607,6 +607,14 @@ in {
>      filesToInstall = ["u-boot-sunxi-with-spl.bin"];
>    };
>  
> +  ubootTuringRK1RK3588 = buildUBoot {

Should this be `ubootTuringPiRK1` instead?
