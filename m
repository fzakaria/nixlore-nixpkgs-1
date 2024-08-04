From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixODBCDrivers.psql: replace with pkgs.psqlodbc, fix qtbase build
Date: Sun, 04 Aug 2024 21:50:11 +0000
Message-ID: <332329.rc1703402232@nixpkgs.nixlore.dev>
In-Reply-To: <332329.patch.ae0d5d9cc8dd@nixpkgs.nixlore.dev>
References: <332329@nixpkgs.nixlore.dev> <332329.patch.ae0d5d9cc8dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332329#discussion_r1703402232
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
> @@ -1,4 +1,4 @@
> -{ fetchurl, stdenv, unixODBC, cmake, postgresql, mariadb, sqlite, zlib, libxml2, dpkg, lib, openssl, libkrb5, libuuid, patchelf, libiconv, fixDarwinDylibNames, fetchFromGitHub }:
> +{ fetchurl, stdenv, unixODBC, cmake, postgresql, mariadb, sqlite, zlib, libxml2, dpkg, lib, openssl, libkrb5, libuuid, patchelf, libiconv, fixDarwinDylibNames, fetchFromGitHub, config }:

Drop the unused `postgresql` parameter, otherwise LGTM.
