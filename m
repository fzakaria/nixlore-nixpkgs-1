From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starpu: init at 1.4.7
Date: Fri, 07 Mar 2025 23:55:16 +0000
Message-ID: <384975.rc1985856847@nixpkgs.nixlore.dev>
In-Reply-To: <384975.r2668644736@nixpkgs.nixlore.dev>
References: <384975@nixpkgs.nixlore.dev> <384975.r2668644736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384975#discussion_r1985856847
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starpu/nix-starpu-shebang.patch b/pkgs/by-name/st/starpu/nix-starpu-shebang.patch
> @@ -0,0 +1,20 @@
> [...]
> + #
> + # Copyright (C) 2022-2025   University of Bordeaux, CNRS (LaBRI UMR 5800), Inria
> +diff --git a/doc/fixLinks.sh b/doc/fixLinks.sh
> +index ee61fc715e..8504d88b40 100755
> +--- a/doc/fixLinks.sh
> ++++ b/doc/fixLinks.sh
> +@@ -1,4 +1,3 @@
> +-#!/bin/bash

I think fixShebangs will do this for you. Not sure. Worth a try.
