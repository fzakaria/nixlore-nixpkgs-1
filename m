From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Xorriso updates
Date: Mon, 25 Mar 2024 00:35:55 +0000
Message-ID: <298162.rc1536951247@nixpkgs.nixlore.dev>
In-Reply-To: <298162.patch.2de37473bba0@nixpkgs.nixlore.dev>
References: <298162@nixpkgs.nixlore.dev> <298162.patch.2de37473bba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298162#discussion_r1536951247
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xorriso/package.nix b/pkgs/by-name/xo/xorriso/package.nix
> @@ -1,45 +1,8 @@
> [...]
> -, libiconv
> -, readline
> -, zlib
> -}:
> +{ libisoburn }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> +libisoburn.overrideAttrs (old: {

Or just put `xorriso = libisoburn;` in `all-packages.nix`?
