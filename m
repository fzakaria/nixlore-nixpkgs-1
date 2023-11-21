From: "deadendpl" <deadendpl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cp-p: init
Date: Tue, 21 Nov 2023 18:02:27 +0000
Message-ID: <269005.rc1400973073@nixpkgs.nixlore.dev>
In-Reply-To: <269005.rc1400958256@nixpkgs.nixlore.dev>
References: <269005@nixpkgs.nixlore.dev> <269005.rc1400958256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269005#discussion_r1400973073
X-GitHub-Login: deadendpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cp-p/default.nix b/pkgs/tools/misc/cp-p/default.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub }:
> +
> +stdenv.mkDerivation {
> +  name = "cp-p";
> +  pname = "cp-p";

When I wanted to build that derivation without `name` it didn't want to build
