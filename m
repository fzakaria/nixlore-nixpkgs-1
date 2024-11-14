From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Thu, 14 Nov 2024 12:15:44 +0000
Message-ID: <355053.rc1842121978@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1836951532@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1836951532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1842121978
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn-berry/default.nix b/pkgs/development/tools/yarn-berry/default.nix
> @@ -43,16 +47,18 @@ stdenv.mkDerivation (finalAttrs: {
>    passthru.updateScript = ./update.sh;
>  
>    passthru.tests = {
> -    version = testers.testVersion {
> -      package = finalAttrs.finalPackage;
> -    };
> +    version = testers.testVersion { package = finalAttrs.finalPackage; };

yes.
```
nixfmt nixpkgs-unstable-2024-08-16
```
which is on current `nixos-unstable` and `master` (and yes thats `nixfmt-rfc-style`)
