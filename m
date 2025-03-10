From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: 2.0.0-unstable-2025-02-20 -> sioyek3-alpha0-unstable-2025-03-05
Date: Mon, 10 Mar 2025 03:13:24 +0000
Message-ID: <387360.rc1986543464@nixpkgs.nixlore.dev>
In-Reply-To: <387360.patch.2450c26f2324@nixpkgs.nixlore.dev>
References: <387360@nixpkgs.nixlore.dev> <387360.patch.2450c26f2324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387360#discussion_r1986543464
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sioyek/package.nix b/pkgs/by-name/si/sioyek/package.nix
> @@ -15,13 +15,13 @@
>  }:
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "sioyek";
> -  version = "2.0.0-unstable-2025-02-20";
> +  version = "sioyek3-alpha0-unstable-2025-03-05";

This is not the correct version tag. This is a known issue with @r-ryantm and sioyek (see [this comment in a previous PR](https://github.com/NixOS/nixpkgs/pull/358123#issuecomment-2674603676_)). 

Checking the repo at the development branch shows that the code is still version 2.0.0.
