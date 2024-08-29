From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 1
Date: Thu, 29 Aug 2024 03:40:42 +0000
Message-ID: <335603.rc1735526488@nixpkgs.nixlore.dev>
In-Reply-To: <335603.patch.0dac464dc878@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev> <335603.patch.0dac464dc878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603#discussion_r1735526488
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
> @@ -97,86 +94,86 @@ let
> [...]
>              Useful in extlinux scenarios if the bootloader doesn't pick the
>              right .dtb file from FDTDIR.
>            '';
>          };
>  
> -        filter = mkOption {
> -          type = types.nullOr types.str;
> +        lib.filter = lib.mkOption {

revert lib.filter
