From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j4-dmenu-desktop: unstable-2023-09-12 -> r3.2
Date: Tue, 11 Jun 2024 14:27:31 +0000
Message-ID: <319066.rc1634991819@nixpkgs.nixlore.dev>
In-Reply-To: <319066@nixpkgs.nixlore.dev>
References: <319066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319066#discussion_r1634991819
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/j4-dmenu-desktop/default.nix b/pkgs/applications/misc/j4-dmenu-desktop/default.nix
> @@ -1,14 +1,14 @@
> -{ lib, stdenv, fetchFromGitHub, cmake, dmenu }:
> +{ lib, stdenv, fetchFromGitHub, cmake, dmenu, fmt, spdlog }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> +stdenv.mkDerivation rec {

Why change from finalAttrs to rec?
