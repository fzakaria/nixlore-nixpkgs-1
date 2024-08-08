From: "david-r-cox" <david-r-cox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soplex: init at 7.1.0
Date: Thu, 08 Aug 2024 19:03:05 +0000
Message-ID: <273296.rc1710119328@nixpkgs.nixlore.dev>
In-Reply-To: <273296.rc1633961134@nixpkgs.nixlore.dev>
References: <273296@nixpkgs.nixlore.dev> <273296.rc1633961134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273296#discussion_r1710119328
X-GitHub-Login: david-r-cox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soplex/package.nix b/pkgs/by-name/so/soplex/package.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, stdenv
> +, cmake
> +, fetchFromGitHub
> +}:
> +
> +stdenv.mkDerivation rec {

TIL -- thanks!
