From: "MikeHorn-git" <MikeHorn-git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wtf: init at 0.5.7
Date: Thu, 15 May 2025 14:30:40 +0000
Message-ID: <407342.rc2091328676@nixpkgs.nixlore.dev>
In-Reply-To: <407342.rc2091284218@nixpkgs.nixlore.dev>
References: <407342@nixpkgs.nixlore.dev> <407342.rc2091284218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407342#discussion_r2091328676
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wt/wtf/package.nix b/pkgs/by-name/wt/wtf/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    cmake
> +    ninja
> +    pkg-config
> +  ];
> +
> +  sourceRoot = "source/src";
> +
> +  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];

Good question. I take if from the [build script](https://github.com/0vercl0k/wtf/blob/main/src/build/build-release.sh), used in the [CI build](https://github.com/0vercl0k/wtf/blob/main/.github/workflows/wtf.yml).
