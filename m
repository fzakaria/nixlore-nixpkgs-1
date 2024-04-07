From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrc-get: 1.5.2 -> 1.8.0
Date: Sun, 07 Apr 2024 09:55:11 +0000
Message-ID: <302297.rc1554887368@nixpkgs.nixlore.dev>
In-Reply-To: <302297.patch.adae70b64598@nixpkgs.nixlore.dev>
References: <302297@nixpkgs.nixlore.dev> <302297.patch.adae70b64598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302297#discussion_r1554887368
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vrc-get/default.nix b/pkgs/tools/misc/vrc-get/default.nix
> @@ -1,28 +1,26 @@
> -{ fetchFromGitHub, lib, rustPlatform, pkg-config, openssl, stdenv, Security, SystemConfiguration }:
> +{ fetchCrate, lib, rustPlatform, pkg-config, openssl, stdenv, Security, SystemConfiguration }:

```suggestion
{ fetchCrate, lib, rustPlatform, pkg-config, stdenv, Security, SystemConfiguration }:
```
