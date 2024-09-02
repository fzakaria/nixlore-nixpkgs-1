From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.minari: 0.4.3 -> 0.5.0
Date: Mon, 02 Sep 2024 13:00:29 +0000
Message-ID: <338197.rc1740892598@nixpkgs.nixlore.dev>
In-Reply-To: <338197.patch.c8daa4dc81bb@nixpkgs.nixlore.dev>
References: <338197@nixpkgs.nixlore.dev> <338197.patch.c8daa4dc81bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338197#discussion_r1740892598
X-GitHub-Login: SuperSandro2000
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

Why not use optional-dependencies.gcs and so on her?
