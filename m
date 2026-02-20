From: "commitmaniac" <commitmaniac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpkgconf: 2.4.3 -> 2.5.1
Date: Fri, 20 Feb 2026 05:17:26 +0000
Message-ID: <424958.rc2831426268@nixpkgs.nixlore.dev>
In-Reply-To: <424958.rc2831385532@nixpkgs.nixlore.dev>
References: <424958@nixpkgs.nixlore.dev> <424958.rc2831385532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424958#discussion_r2831426268
X-GitHub-Login: commitmaniac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpkgconf/package.nix b/pkgs/by-name/li/libpkgconf/package.nix
> @@ -2,17 +2,20 @@
> [...]
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "pkgconf";
> -  version = "2.4.3";
> +  version = "2.5.1";
>  
>    src = fetchurl {

[No, per this reply](https://github.com/NixOS/nixpkgs/pull/424958#discussion_r2208444897). Unless this has changed.
