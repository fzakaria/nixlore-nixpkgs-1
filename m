From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxedo-drivers: 3.2.14 -> 4.5.0
Date: Mon, 03 Jun 2024 05:35:21 +0000
Message-ID: <316708.rc1623805007@nixpkgs.nixlore.dev>
In-Reply-To: <316708.rc1623635053@nixpkgs.nixlore.dev>
References: <316708@nixpkgs.nixlore.dev> <316708.rc1623635053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316708#discussion_r1623805007
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  meta = {
> +    broken = stdenv.isAarch64 || (lib.versionOlder kernel.version "5.5");
> +    description = "Keyboard and hardware I/O driver for TUXEDO Computers laptops";
> +    homepage = "https://gitlab.com/tuxedocomputers/development/packages/tuxedo-drivers";
> +    license = lib.licenses.gpl3Plus;
> +    longDescription = ''
> +      This driver provides support for Fn keys, brightness/color/mode for most TUXEDO

Then I would suggest to add "Hardware IO driver" without "for Tuxedo Control Center"
