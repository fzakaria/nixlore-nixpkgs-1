From: "rennsax" <rennsax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xmake: 2.9.4 -> 2.9.5
Date: Thu, 26 Sep 2024 02:35:18 +0000
Message-ID: <343185.rc1776223966@nixpkgs.nixlore.dev>
In-Reply-To: <343185.rc1776222002@nixpkgs.nixlore.dev>
References: <343185@nixpkgs.nixlore.dev> <343185.rc1776222002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343185#discussion_r1776223966
X-GitHub-Login: rennsax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/xmake/default.nix b/pkgs/development/tools/build-managers/xmake/default.nix
> @@ -1,48 +1,29 @@
> [...]
> +  ...
>  }:
> -
>  stdenv.mkDerivation rec {
>    pname = "xmake";
> -  version = "2.9.4";
> -
> +  version = "v2.9.5";

Which version are you reviewing?

https://github.com/rennsax/nixpkgs/blob/1fe3e73b85eb5a16e2111dbf78b621439f0b1f2b/pkgs/development/tools/build-managers/xmake/default.nix#L1-L5
