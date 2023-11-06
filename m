From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cutter: use python 3.10
Date: Mon, 06 Nov 2023 15:17:59 +0000
Message-ID: <263951.rc1383500994@nixpkgs.nixlore.dev>
In-Reply-To: <263951.rc1382380743@nixpkgs.nixlore.dev>
References: <263951@nixpkgs.nixlore.dev> <263951.rc1382380743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263951#discussion_r1383500994
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19919,7 +19919,10 @@ with pkgs;
>  
>    rizinPlugins = recurseIntoAttrs rizin.plugins;
>  
> -  cutter = libsForQt5.callPackage ../development/tools/analysis/rizin/cutter.nix { };
> +  cutter = libsForQt5.callPackage ../development/tools/analysis/rizin/cutter.nix {
> +    ## as of 2023-10-27: pyside2 is unsupported on python 3.11

updated
