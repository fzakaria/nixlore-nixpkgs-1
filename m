From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] rename packages to fit package naming conventions
Date: Wed, 12 Jun 2024 13:47:02 +0000
Message-ID: <319219.rc1636497707@nixpkgs.nixlore.dev>
In-Reply-To: <319219.patch.6b03ee8b36b0@nixpkgs.nixlore.dev>
References: <319219@nixpkgs.nixlore.dev> <319219.patch.6b03ee8b36b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319219#discussion_r1636497707
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cunit/default.nix b/pkgs/tools/misc/cunit/default.nix
> @@ -1,14 +1,14 @@
>  { lib, stdenv, fetchurl, autoconf, automake, libtool, autoreconfHook}:
>  
> -stdenv.mkDerivation rec {

We should probably split out such bigger changes to make them easy to review and get them in faster than in this bigger PR.
