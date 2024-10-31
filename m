From: "fbettag" <fbettag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Transmission: add `darwin` .dmg and .app
Date: Thu, 31 Oct 2024 09:14:17 +0000
Message-ID: <352502.rc1824123452@nixpkgs.nixlore.dev>
In-Reply-To: <352502.rc1823743248@nixpkgs.nixlore.dev>
References: <352502@nixpkgs.nixlore.dev> <352502.rc1823743248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352502#discussion_r1824123452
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

probably if i make it a separate package as suggested by @emilazy
