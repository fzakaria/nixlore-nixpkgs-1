From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openttd: 13.4 -> 14.1
Date: Mon, 15 Apr 2024 04:38:44 +0000
Message-ID: <303969.rc1565171292@nixpkgs.nixlore.dev>
In-Reply-To: <303969.rc1564942475@nixpkgs.nixlore.dev>
References: <303969@nixpkgs.nixlore.dev> <303969.rc1564942475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303969#discussion_r1565171292
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openttd/default.nix b/pkgs/games/openttd/default.nix
> @@ -32,11 +32,11 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "openttd";
> -  version = "13.4";
> +  version = "14.0";
>  
> -  src = fetchurl {
> +  src = fetchzip {

Using `fetchzip` is wrong because a xz tarball is being downloaded. Could you please review PRs of first-time contributors with more care? This could've just been merged in its original version with a simple squash to rename the commit without your nitpicking.
