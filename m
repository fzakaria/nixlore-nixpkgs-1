From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Initial RK3588 support in nixpkgs
Date: Fri, 01 Mar 2024 22:15:41 +0000
Message-ID: <292667.rc1509629110@nixpkgs.nixlore.dev>
In-Reply-To: <292667.patch.d245844528d5@nixpkgs.nixlore.dev>
References: <292667@nixpkgs.nixlore.dev> <292667.patch.d245844528d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292667#discussion_r1509629110
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -21,15 +21,17 @@
> [...]
>  let
> -  defaultVersion = "2023.07.02";
> +  defaultVersion = "2024.01";
>    defaultSrc = fetchurl {
>      url = "https://ftp.denx.de/pub/u-boot/u-boot-${defaultVersion}.tar.bz2";
> -    hash = "sha256-a2pIWBwUq7D5W9h8GvTXQJIkBte4AQAqn5Ryf93gIdU=";
> +    hash = "sha256-uZYR8e0je/NUG9yENLaMlqbgWWcGH5kkQ8swqr6+9bM=";
>    };

Can you extract the upgrade to 2024.01 in a different PR? This will need testing and validation on the existing builds too.
