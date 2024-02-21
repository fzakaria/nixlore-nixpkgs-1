From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.r8168: 8.048.03 -> 8.052.01
Date: Wed, 21 Feb 2024 17:05:51 +0000
Message-ID: <290379.rc1497941702@nixpkgs.nixlore.dev>
In-Reply-To: <290379.patch.ef22d82d56fc@nixpkgs.nixlore.dev>
References: <290379@nixpkgs.nixlore.dev> <290379.patch.ef22d82d56fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290379#discussion_r1497941702
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/r8168/default.nix b/pkgs/os-specific/linux/r8168/default.nix
> @@ -6,18 +6,16 @@ let modDestDir = "$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/wi
> [...]
> -  version = "8.048.03";
> +  version = "8.052.01";
>  
>    # This is a mirror. The original website[1] doesn't allow non-interactive
>    # downloads, instead emailing you a download link.
>    # [1] https://www.realtek.com/en/component/zoo/category/network-interface-controllers-10-100-1000m-gigabit-ethernet-pci-express-software
> -  # I've verified manually (`diff -r`) that the source code for version 8.046.00
> -  # is the same as the one available on the realtek website.

Did you verify this for the updated version?
