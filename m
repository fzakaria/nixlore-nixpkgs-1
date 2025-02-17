From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.qcodes: 0.50.1 -> 0.51.0
Date: Mon, 17 Feb 2025 15:45:18 +0000
Message-ID: <382790.rc1958444748@nixpkgs.nixlore.dev>
In-Reply-To: <382790.patch.eaca584353c3@nixpkgs.nixlore.dev>
References: <382790@nixpkgs.nixlore.dev> <382790.patch.eaca584353c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382790#discussion_r1958444748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qcodes/default.nix b/pkgs/development/python-modules/qcodes/default.nix
> @@ -55,20 +55,30 @@
> [...]
>      owner = "microsoft";
>      repo = "Qcodes";
>      tag = "v${version}";
> -    hash = "sha256-oNJVOz2FMMhUkYIajeWwRmHzLcXu5qTSQzjk0gciOnE=";
> +    hash = "sha256-QgCMoZrC3ZCo8yayRXw9fvBj5xi+XH2x/E1MuQFULPo=";
>    };
>  
> +  # Remove the `asyncio_default_fixture_loop_scope` option as it has been introduced in newer `pytest-asyncio` v0.24

We now have at least 0.25.2
