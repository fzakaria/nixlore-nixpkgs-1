From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xtensor: 0.25.0 -> 0.26.0
Date: Sat, 21 Jun 2025 09:53:32 +0000
Message-ID: <414307.rc2159993875@nixpkgs.nixlore.dev>
In-Reply-To: <414307.patch.01ef7f25bd9d@nixpkgs.nixlore.dev>
References: <414307@nixpkgs.nixlore.dev> <414307.patch.01ef7f25bd9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414307#discussion_r2159993875
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xt/xtensor/package.nix b/pkgs/by-name/xt/xtensor/package.nix
> @@ -13,21 +13,17 @@
> [...]
>  
> -  # See https://github.com/xtensor-stack/xtensor/pull/2821
> -  patches = lib.optionals stdenv.cc.isClang [ ./0001-Fix-clang-build-errors-on-darwin.patch ];
> +  nativeBuildInputs = [ cmake ];
>  
> -  nativeBuildInputs = [
> -    cmake
> -  ];

Not a blocker, but such changes are more noise than anything else.
