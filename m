From: "justinlime" <justinlime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lsix: Fix Font Issues
Date: Wed, 17 Jan 2024 00:53:24 +0000
Message-ID: <281392.rc1454277826@nixpkgs.nixlore.dev>
In-Reply-To: <281392.rc1454193186@nixpkgs.nixlore.dev>
References: <281392@nixpkgs.nixlore.dev> <281392.rc1454193186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281392#discussion_r1454277826
X-GitHub-Login: justinlime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/lsix/default.nix b/pkgs/tools/graphics/lsix/default.nix
> @@ -1,17 +1,17 @@
> -{ lib, stdenvNoCC, fetchFromGitHub, makeWrapper, imagemagick }:
> +{ lib, stdenv, fetchFromGitHub, makeBinaryWrapper, imagemagick }:
>  
> -stdenvNoCC.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

Amended the changes you requested
