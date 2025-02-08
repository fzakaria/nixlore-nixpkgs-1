From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nixpkgs-updaters-library: init at 1.0.2
Date: Sat, 08 Feb 2025 11:04:23 +0000
Message-ID: <376386.rc1947597059@nixpkgs.nixlore.dev>
In-Reply-To: <376386.rc1947585068@nixpkgs.nixlore.dev>
References: <376386@nixpkgs.nixlore.dev> <376386.rc1947585068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376386#discussion_r1947597059
X-GitHub-Login: GaetanLepage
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

Then, you should either wrap the main program to provide a custom `$PATH` or directly patch the path to those programs in the python code.
