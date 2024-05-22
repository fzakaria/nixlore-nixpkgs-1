From: "thenhnn" <thenhnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/filesender: init
Date: Wed, 22 May 2024 05:36:08 +0000
Message-ID: <313473.rc1609285892@nixpkgs.nixlore.dev>
In-Reply-To: <313473.rc1609279466@nixpkgs.nixlore.dev>
References: <313473@nixpkgs.nixlore.dev> <313473.rc1609279466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313473#discussion_r1609285892
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filesender/package.nix b/pkgs/by-name/fi/filesender/package.nix
> @@ -0,0 +1,39 @@
> +{
> +  stdenv,
> +  fetchFromGitHub,
> +  lib,
> +  nixosTests,
> +}:
> +stdenv.mkDerivation rec {

Thanks! I've replaced rec with finalAttrs.
