From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.outlines: 0.0.46 -> 0.1.4
Date: Sat, 07 Dec 2024 23:27:05 +0000
Message-ID: <357313.rc1874579705@nixpkgs.nixlore.dev>
In-Reply-To: <357313.rc1848637000@nixpkgs.nixlore.dev>
References: <357313@nixpkgs.nixlore.dev> <357313.rc1848637000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357313#discussion_r1874579705
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/outlines-core/default.nix b/pkgs/development/python-modules/outlines-core/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  build-system = [
> +    cargo
> +    rustPlatform.cargoSetupHook
> +    rustc
> +    setuptools-rust
> +    setuptools-scm
> +  ];

Not sure what happened, but it's still here
