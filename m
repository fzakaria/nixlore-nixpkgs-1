From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] rename packages to fit package naming conventions
Date: Thu, 13 Jun 2024 10:20:21 +0000
Message-ID: <319219.rc1637968241@nixpkgs.nixlore.dev>
In-Reply-To: <319219.rc1636497707@nixpkgs.nixlore.dev>
References: <319219@nixpkgs.nixlore.dev> <319219.rc1636497707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319219#discussion_r1637968241
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cunit/default.nix b/pkgs/tools/misc/cunit/default.nix
> @@ -1,14 +1,14 @@
>  { lib, stdenv, fetchurl, autoconf, automake, libtool, autoreconfHook}:
>  
> -stdenv.mkDerivation rec {

ok im going to split this up
