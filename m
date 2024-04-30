From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openasar: unstable-2023-10-24 -> 0-unstable-2024-01-13, move out of discord, adpot, update script
Date: Tue, 30 Apr 2024 16:08:00 +0000
Message-ID: <307836.rc1585123529@nixpkgs.nixlore.dev>
In-Reply-To: <307836.rc1584177598@nixpkgs.nixlore.dev>
References: <307836@nixpkgs.nixlore.dev> <307836.rc1584177598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307836#discussion_r1585123529
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openasar/package.nix b/pkgs/by-name/op/openasar/package.nix
> @@ -1,14 +1,14 @@
> -{ lib, stdenv, fetchFromGitHub, nodejs, bash, asar, unzip }:
> +{ lib, stdenv, fetchFromGitHub, unstableGitUpdater, nodejs, bash, asar, unzip }:
>  
>  stdenv.mkDerivation rec {

I normally do that too, but I didn't really clean it up, only moved it.
