From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.arm-preprocessing: init at 0.2.0
Date: Mon, 24 Jun 2024 23:37:51 +0000
Message-ID: <289823.rc1651770571@nixpkgs.nixlore.dev>
In-Reply-To: <289823.patch.9a51fe0516ea@nixpkgs.nixlore.dev>
References: <289823@nixpkgs.nixlore.dev> <289823.patch.9a51fe0516ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289823#discussion_r1651770571
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arm-preprocessing/default.nix b/pkgs/development/python-modules/arm-preprocessing/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    "niaarm"
> +    "pandas"
> +    "scikit-learn"
> +  ];
> +
> +  nativeBuildInputs = [
> +    poetry-core
> +    pythonRelaxDepsHook

According to #319573 adding `pythonRelaxDepsHook` is no longer necessary.

You might need to rebase in order to build package locally.
