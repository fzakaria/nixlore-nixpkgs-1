From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xgrammar: add aarch64-darwin support
Date: Fri, 18 Jul 2025 09:36:24 +0000
Message-ID: <424179.rc2215587936@nixpkgs.nixlore.dev>
In-Reply-To: <424179.patch.b4d12025741c@nixpkgs.nixlore.dev>
References: <424179@nixpkgs.nixlore.dev> <424179.patch.b4d12025741c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424179#discussion_r2215587936
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xgrammar/default.nix b/pkgs/development/python-modules/xgrammar/default.nix
> @@ -56,16 +56,16 @@ buildPythonPackage rec {
>        torch
>        transformers
>      ]
> -    ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [
> +    ++ lib.optional (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64)
>        triton

but there is one more line with a package, the ; is not needed
