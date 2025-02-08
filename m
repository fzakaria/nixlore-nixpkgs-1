From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flatpak: 1.14.10 -> 1.16.0
Date: Sat, 08 Feb 2025 07:21:06 +0000
Message-ID: <373891.rc1947501442@nixpkgs.nixlore.dev>
In-Reply-To: <373891.patch.ae96b319207d@nixpkgs.nixlore.dev>
References: <373891@nixpkgs.nixlore.dev> <373891.patch.ae96b319207d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373891#discussion_r1947501442
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
> @@ -89,163 +94,137 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        src = ./fix-icon-validation.patch;
>        inherit (builtins) storeDir;
>      };
>  
> -    updateScript = nix-update-script { };
> -
>      tests = {
> -      cross = pkgsCross.aarch64-multiplatform.flatpak;

@getchoo curious why the cross compilation test was dropped? if we can keep that test in whatever way better fits your packaging idioms let me know & i'd be happy to PR that :)
