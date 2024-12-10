From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genemichaels: 0.1.21 -> 0.5.7
Date: Tue, 10 Dec 2024 03:06:36 +0000
Message-ID: <363473.rc1877183803@nixpkgs.nixlore.dev>
In-Reply-To: <363473.rc1876902375@nixpkgs.nixlore.dev>
References: <363473@nixpkgs.nixlore.dev> <363473.rc1876902375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363473#discussion_r1877183803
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

Not a problem and totally understandable. Thanks for reviewing and making sure we are keeping with best practices.
