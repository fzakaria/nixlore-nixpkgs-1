From: "fbettag" <fbettag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Transmission: add `darwin` .dmg and .app
Date: Thu, 31 Oct 2024 09:15:33 +0000
Message-ID: <352502.rc1824125018@nixpkgs.nixlore.dev>
In-Reply-To: <352502.rc1823743521@nixpkgs.nixlore.dev>
References: <352502@nixpkgs.nixlore.dev> <352502.rc1823743521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352502#discussion_r1824125018
X-GitHub-Login: fbettag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transmission/default.nix b/pkgs/applications/networking/p2p/transmission/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, callPackage }:
> +
> +let
> +  self = rec {
> +    transmission_4 =

i was thinking more of that if a linux maintainer changes the version and hash for linux, then he does not have a way to verify that the osx build still works. so my thinking wars that they are individually meta'd. Also because stuff like non-redist libaries like apple emoji's might be packed into it.
