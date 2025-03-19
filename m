From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.awkward: 2.7.4 -> 2.8.0
Date: Wed, 19 Mar 2025 23:42:50 +0000
Message-ID: <391399.rc2004486538@nixpkgs.nixlore.dev>
In-Reply-To: <391399.patch.034eb0404681@nixpkgs.nixlore.dev>
References: <391399@nixpkgs.nixlore.dev> <391399.patch.034eb0404681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391399#discussion_r2004486538
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awkward/default.nix b/pkgs/development/python-modules/awkward/default.nix
> @@ -62,31 +61,15 @@ buildPythonPackage rec {
> [...]
> +  ];
>  
> -  disabledTestPaths =
> -    [
> -      # Need to be run on a GPU platform.
> -      "tests-cuda"
> -    ]
> -    ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [

This is thanks to the llvm patch, right?
