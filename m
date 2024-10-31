From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Transmission: add `darwin` .dmg and .app
Date: Thu, 31 Oct 2024 03:54:56 +0000
Message-ID: <352502.rc1823743248@nixpkgs.nixlore.dev>
In-Reply-To: <352502.r2406891506@nixpkgs.nixlore.dev>
References: <352502@nixpkgs.nixlore.dev> <352502.r2406891506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352502#discussion_r1823743248
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transmission/default.nix b/pkgs/applications/networking/p2p/transmission/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, callPackage }:
> +
> +let
> +  self = rec {

Is it possible to use `finalAttrs` rather than `rec` here?
