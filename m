From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.minari: 0.4.3 -> 0.5.0
Date: Mon, 02 Sep 2024 14:00:39 +0000
Message-ID: <338197.rc1740968542@nixpkgs.nixlore.dev>
In-Reply-To: <338197.rc1740892598@nixpkgs.nixlore.dev>
References: <338197@nixpkgs.nixlore.dev> <338197.rc1740892598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338197#discussion_r1740968542
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/minari/default.nix b/pkgs/development/python-modules/minari/default.nix
> @@ -33,56 +39,74 @@ buildPythonPackage rec {
> [...]
> +    h5py
> +    jax
> +    jaxlib
> +    mktestdocs
> +    pyarrow
> +    pytestCheckHook
> +    tqdm
> +  ];

I started doing that but:
- I basically had to add them all, so it was not that neat.
- I needed to explicitly add `jaxlib`
Hence, I decided to take the fully explicit route. Though, I don't bother changing it back and use `optional-dependencies`. As you prefer.
