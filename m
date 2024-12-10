From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genemichaels: 0.1.21 -> 0.5.7
Date: Tue, 10 Dec 2024 02:46:34 +0000
Message-ID: <363473.rc1877168089@nixpkgs.nixlore.dev>
In-Reply-To: <363473.rc1876902375@nixpkgs.nixlore.dev>
References: <363473@nixpkgs.nixlore.dev> <363473.rc1876902375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363473#discussion_r1877168089
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/genemichaels/package.nix b/pkgs/by-name/ge/genemichaels/package.nix
> @@ -1,23 +1,29 @@
> [...]
> +    repo = "genemichaels";
> +    rev = "genemichaels-v${version}";
> +    hash = "sha256-qPyIC9AbRQI+inBft7Dd5R5v+tXtJcZdiV4lBIBwpyM=";
>    };
> +
> +  cargoHash = "sha256-yPxgYf8N3Dqns/uKhdM++jpzG7zTPhCVVq+7WA9G/SM=";
> +
> +  cargoBuildFlags = [ "--package ${pname}" ];

This is also the reason I only bumped the package to version 0.5.7 instead of 0.5.10 which was the latest at the time. Looks like there is a 0.5.11 now but it still is failing in CI.
