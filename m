From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luaPackages: update on 2024-08-07
Date: Thu, 08 Aug 2024 21:23:53 +0000
Message-ID: <333087.rc1710316536@nixpkgs.nixlore.dev>
In-Reply-To: <333087.rc1709557201@nixpkgs.nixlore.dev>
References: <333087@nixpkgs.nixlore.dev> <333087.rc1709557201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333087#discussion_r1710316536
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -2063,14 +2065,14 @@ buildLuarocksPackage {
>  luarocks-build-treesitter-parser = callPackage({ buildLuarocksPackage, fetchurl, fetchzip, luaOlder, luafilesystem }:
>  buildLuarocksPackage {
>    pname = "luarocks-build-treesitter-parser";
> -  version = "4.1.0-1";
> +  version = "5.0.0-1";

Thanks, it works indeed.
I have pushed the revert.
