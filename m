From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 2023.12.1+402 -> 2024.04.1+738
Date: Wed, 08 May 2024 21:54:46 +0000
Message-ID: <310127.rc1594736645@nixpkgs.nixlore.dev>
In-Reply-To: <310127.patch.d479b819a1bd@nixpkgs.nixlore.dev>
References: <310127@nixpkgs.nixlore.dev> <310127.patch.d479b819a1bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310127#discussion_r1594736645
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -183,6 +184,11 @@ in
>  
>        unzip -q ${mathJaxSrc} -d dependencies/mathjax-27
>  
> +     # As of Chocolate Cosmos, node 18.19.1 is used for runtime
> +     # 18.18.2 is still used for build
> +     # see https://github.com/rstudio/rstudio/commit/facb5cf1ab38fe77813aaf36590804e4f865d780
> +     mkdir -p dependencies/common/node/18.19.1

Is this really needed? I don't know how node works, so perfectly possible that it is. Just asking.
