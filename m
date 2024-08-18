From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manifold: init at 2.5.1-unstable-2024-08-18
Date: Sun, 18 Aug 2024 07:27:41 +0000
Message-ID: <335412.rc1720913045@nixpkgs.nixlore.dev>
In-Reply-To: <335412.patch.c2d1d1383af6@nixpkgs.nixlore.dev>
References: <335412@nixpkgs.nixlore.dev> <335412.patch.c2d1d1383af6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335412#discussion_r1720913045
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manifold/package.nix b/pkgs/by-name/ma/manifold/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    tbb
> +    clipper2
> +  ];
> +
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"
> +    "-DBUILD_SHARED_LIBS=ON"
> +    "-DMANIFOLD_TEST=ON"

I think `MANIFOLD_TEST` is default to `ON` already?
