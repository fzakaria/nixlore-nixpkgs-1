From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.minari: 0.4.3 -> 0.5.0
Date: Tue, 03 Sep 2024 11:38:14 +0000
Message-ID: <338197.rc1741905276@nixpkgs.nixlore.dev>
In-Reply-To: <338197.rc1740892598@nixpkgs.nixlore.dev>
References: <338197@nixpkgs.nixlore.dev> <338197.rc1740892598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338197#discussion_r1741905276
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

you can make this convenient like https://github.com/NixOS/nixpkgs/blob/21576aba43e604a95cc45c25248f39f3989ebe36/pkgs/by-name/mu/music-assistant/package.nix#L108
