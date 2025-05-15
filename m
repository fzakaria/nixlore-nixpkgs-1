From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wtf: init at 0.5.7
Date: Thu, 15 May 2025 14:51:20 +0000
Message-ID: <407342.rc2091378667@nixpkgs.nixlore.dev>
In-Reply-To: <407342.rc2091284218@nixpkgs.nixlore.dev>
References: <407342@nixpkgs.nixlore.dev> <407342.rc2091284218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407342#discussion_r2091378667
X-GitHub-Login: Sigmanificient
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

I meant on nixpkgs cmake builder
