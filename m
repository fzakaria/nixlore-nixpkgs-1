From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.skops: init at 0.10
Date: Thu, 02 May 2024 05:59:36 +0000
Message-ID: <307515.rc1587100991@nixpkgs.nixlore.dev>
In-Reply-To: <307515.patch.d1d926adf9cd@nixpkgs.nixlore.dev>
References: <307515@nixpkgs.nixlore.dev> <307515.patch.d1d926adf9cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307515#discussion_r1587100991
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skops/default.nix b/pkgs/development/python-modules/skops/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +    lightgbm
> +    pandas
> +    matplotlib
> +    flaky
> +    quantile-forest
> +  ];
> +
> +  pythonRelaxDeps = [ "pytest" ];

```suggestion
```
Since pytest is not an "install requirements", pythonRelaxDeps should not be needed.
