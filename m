From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: fix tests + minimize set of cloned submodules
Date: Wed, 12 Mar 2025 22:21:15 +0000
Message-ID: <374694.rc1992375841@nixpkgs.nixlore.dev>
In-Reply-To: <374694.patch.0ce1f02b4077@nixpkgs.nixlore.dev>
References: <374694@nixpkgs.nixlore.dev> <374694.patch.0ce1f02b4077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374694#discussion_r1992375841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -67,6 +126,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: rec {
>      description = "Fast usermode x86 and x86-64 emulator for Arm64 Linux";
>      homepage = "https://fex-emu.com/";
>      platforms = [ "aarch64-linux" ];
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];

```suggestion
```
thats the default
