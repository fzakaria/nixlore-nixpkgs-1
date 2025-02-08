From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nixpkgs-updaters-library: init at 1.0.2
Date: Sat, 08 Feb 2025 11:02:21 +0000
Message-ID: <376386.rc1947592698@nixpkgs.nixlore.dev>
In-Reply-To: <376386.rc1947585068@nixpkgs.nixlore.dev>
References: <376386@nixpkgs.nixlore.dev> <376386.rc1947585068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376386#discussion_r1947592698
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-updaters-library/default.nix b/pkgs/development/python-modules/nixpkgs-updaters-library/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    platformdirs
> +    typer
> +  ];
> +
> +  buildInputs = [
> +    nix-prefetch-git
> +    nurl
> +  ];

https://github.com/NixOS/nixpkgs/pull/376386#discussion_r1929867337
