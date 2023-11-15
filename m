From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNpmPackages: add missing deependencies
Date: Wed, 15 Nov 2023 18:09:11 +0000
Message-ID: <267489.rc1394583477@nixpkgs.nixlore.dev>
In-Reply-To: <267489.rc1393005093@nixpkgs.nixlore.dev>
References: <267489@nixpkgs.nixlore.dev> <267489.rc1393005093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267489#discussion_r1394583477
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
> @@ -1,4 +1,11 @@
> -{ lib, stdenv, fetchNpmDeps, buildPackages, nodejs } @ topLevelArgs:
> +{ lib
> +, stdenv
> +, fetchNpmDeps
> +, buildPackages
> +, nodejs
> +, cctools

I wasn't aware of that. I changed it to accept `darwin` instead.
