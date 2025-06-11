From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libretro.mkLibretroCore: switch to lib.extendMkDerivation
Date: Wed, 11 Jun 2025 16:59:35 +0000
Message-ID: <415870.rc2140673370@nixpkgs.nixlore.dev>
In-Reply-To: <415870.patch.fd306e92f05d@nixpkgs.nixlore.dev>
References: <415870@nixpkgs.nixlore.dev> <415870.patch.fd306e92f05d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415870#discussion_r2140673370
X-GitHub-Login: jopejoe1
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

Should this not be `normalizeCore`?
```suggestion
    "normalizeCore"
```
