From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scsh: 0.7pre -> unstable-2024-03-10
Date: Tue, 12 Mar 2024 14:06:22 +0000
Message-ID: <294889.rc1521533650@nixpkgs.nixlore.dev>
In-Reply-To: <294889.rc1521416316@nixpkgs.nixlore.dev>
References: <294889@nixpkgs.nixlore.dev> <294889.rc1521416316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294889#discussion_r1521533650
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/scsh/default.nix b/pkgs/development/interpreters/scsh/default.nix
> @@ -1,30 +1,23 @@
> -{ lib, stdenv, fetchFromGitHub, autoreconfHook, scheme48, fetchpatch }:
> +{ lib, stdenv, fetchFromGitHub, autoreconfHook, scheme48, unstableGitUpdater }:
>  
>  stdenv.mkDerivation {
>    pname = "scsh";
> -  version = "0.7pre";
> +  version = "unstable-2024-03-09";

Fixed. Thanks!
