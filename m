From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cygwin: add as a cross-compilation target, and get bash.exe to compile
Date: Thu, 07 Nov 2024 04:34:56 +0000
Message-ID: <354137.rc1832040957@nixpkgs.nixlore.dev>
In-Reply-To: <354137.patch.b6262e05e9cc@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev> <354137.patch.b6262e05e9cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137#discussion_r1832040957
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cocom-tool-set/package.nix b/pkgs/by-name/co/cocom-tool-set/package.nix
> @@ -0,0 +1,30 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchgit,
> +  bison,
> +}:
> +stdenv.mkDerivation rec {

Please use `finalAttrs:` instead of `rec`
