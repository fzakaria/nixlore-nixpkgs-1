From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: add efiBootOptionDescription option
Date: Sun, 07 Jul 2024 22:57:32 +0000
Message-ID: <325347.rc1667783182@nixpkgs.nixlore.dev>
In-Reply-To: <325347.patch.b37217e3a7ad@nixpkgs.nixlore.dev>
References: <325347@nixpkgs.nixlore.dev> <325347.patch.b37217e3a7ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325347#discussion_r1667783182
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -317,6 +319,21 @@ in {
> [...]
> +    efiBootOptionDescription = mkOption {
> +      default = null;
> +      type = types.nullOr types.str;
> +      description = ''
> +        Invoke `bootctl` with the `--efi-boot-option-description` option,
> +        which specifies the boot entry name.
> +
> +        This option allows a user to distringuish between separate bootloaders

distinguish
