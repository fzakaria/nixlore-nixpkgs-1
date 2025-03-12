From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: fix tests + minimize set of cloned submodules
Date: Wed, 12 Mar 2025 22:22:24 +0000
Message-ID: <374694.rc1992376823@nixpkgs.nixlore.dev>
In-Reply-To: <374694.patch.0ce1f02b4077@nixpkgs.nixlore.dev>
References: <374694@nixpkgs.nixlore.dev> <374694.patch.0ce1f02b4077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374694#discussion_r1992376823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -2,31 +2,58 @@
> [...]
> +        External/drm-headers \
> +        External/jemalloc \
> +        External/jemalloc_glibc \
> +        External/robin-map \
> +        External/vixl \
> +        Source/Common/cpp-optparse \
> +        External/Catch2 \
> +        External/xbyak

Why are we not using our versions of those libraries?
