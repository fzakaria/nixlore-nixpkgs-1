From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lintrunner: init at 0.12.7
Date: Wed, 29 Jan 2025 13:19:56 +0000
Message-ID: <377405.rc1933867816@nixpkgs.nixlore.dev>
In-Reply-To: <377405.r2581007638@nixpkgs.nixlore.dev>
References: <377405@nixpkgs.nixlore.dev> <377405.r2581007638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377405#discussion_r1933867816
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lintrunner/default.nix b/pkgs/development/python-modules/lintrunner/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  nativeBuildInputs = [
> +    maturin
> +    rustPlatform.cargoSetupHook
> +    rustPlatform.maturinBuildHook
> +    cargo
> +    rustc
> +  ];
> +

Could you add tests with `pythonImportsCheck` and `pytestCheckHook`?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#testing-python-packages-testing-python-packages
