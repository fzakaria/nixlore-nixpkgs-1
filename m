From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flatpak: 1.14.10 -> 1.16.0
Date: Mon, 10 Feb 2025 04:06:54 +0000
Message-ID: <373891.rc1948370412@nixpkgs.nixlore.dev>
In-Reply-To: <373891.rc1947501442@nixpkgs.nixlore.dev>
References: <373891@nixpkgs.nixlore.dev> <373891.rc1947501442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373891#discussion_r1948370412
X-GitHub-Login: getchoo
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

Just a merge conflict mistake. I'm fine with keeping it as I tend to use `pkgsCross` a lot as well

Edit: opened https://github.com/NixOS/nixpkgs/pull/381078 to add it back
