From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxedo-drivers: 3.2.14 -> 4.5.0
Date: Sun, 02 Jun 2024 18:55:02 +0000
Message-ID: <316708.rc1623634796@nixpkgs.nixlore.dev>
In-Reply-To: <316708.patch.b8ef83fc0c4a@nixpkgs.nixlore.dev>
References: <316708@nixpkgs.nixlore.dev> <316708.patch.b8ef83fc0c4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316708#discussion_r1623634796
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    description = "Keyboard and hardware I/O driver for TUXEDO Computers laptops";
> +    homepage = "https://gitlab.com/tuxedocomputers/development/packages/tuxedo-drivers";
> +    license = lib.licenses.gpl3Plus;
> +    longDescription = ''
> +      This driver provides support for Fn keys, brightness/color/mode for most TUXEDO
> +      keyboards (except white backlight-only models).
> +
> +      Can be used with the "hardware.tuxedo-keyboard" NixOS module.

```suggestion
      Can be used with the "hardware.tuxedo-drivers" NixOS module.
```
