From: "Pizmovc" <Pizmovc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argc: 1.14.0 -> 1.19.0
Date: Wed, 24 Jul 2024 06:16:09 +0000
Message-ID: <324665.rc1689195877@nixpkgs.nixlore.dev>
In-Reply-To: <324665.rc1686741673@nixpkgs.nixlore.dev>
References: <324665@nixpkgs.nixlore.dev> <324665.rc1686741673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324665#discussion_r1689195877
X-GitHub-Login: Pizmovc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argc/package.nix b/pkgs/by-name/ar/argc/package.nix
> @@ -1,6 +1,7 @@
>  {
>    lib,
>    buildPackages,
> +  pkgs,
>    pkgsCross,
>    rustPlatform,
>    stdenv,

Fixed in 8d9fa3c75d4c
