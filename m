From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libretro.mkLibretroCore: switch to lib.extendMkDerivation
Date: Wed, 11 Jun 2025 20:13:13 +0000
Message-ID: <415870.rc2140978320@nixpkgs.nixlore.dev>
In-Reply-To: <415870.rc2140673370@nixpkgs.nixlore.dev>
References: <415870@nixpkgs.nixlore.dev> <415870.rc2140673370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415870#discussion_r2140978320
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/libretro/mkLibretroCore.nix b/pkgs/applications/emulators/libretro/mkLibretroCore.nix
> @@ -6,96 +6,94 @@
> [...]
>      "extraBuildInputs"
>      "extraNativeBuildInputs"
>      "libretroCore"
> -    "makefile"
> -    "normalizeCore"
> -    "passthru"
> -    "meta"
> +    "normalizeCode"

Nice catch, fixed.
