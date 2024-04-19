From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] jan: enable ozone wayland support
Date: Fri, 19 Apr 2024 06:24:29 +0000
Message-ID: <305239.rc1571880561@nixpkgs.nixlore.dev>
In-Reply-To: <305239.r2010618268@nixpkgs.nixlore.dev>
References: <305239@nixpkgs.nixlore.dev> <305239.r2010618268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305239#discussion_r1571880561
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jan/package.nix b/pkgs/by-name/ja/jan/package.nix
> @@ -1,7 +1,4 @@
> -{ lib
> -, appimageTools
> -, fetchurl
> -}:
> +{ lib, appimageTools, fetchurl, makeWrapper }:

Please keep the same style, just add `makeWrapper` at the end of the list.
