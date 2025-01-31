From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torcheval: init at 0.0.7
Date: Fri, 31 Jan 2025 22:08:40 +0000
Message-ID: <376129.rc1938034541@nixpkgs.nixlore.dev>
In-Reply-To: <376129.patch.72395f05c53e@nixpkgs.nixlore.dev>
References: <376129@nixpkgs.nixlore.dev> <376129.patch.72395f05c53e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376129#discussion_r1938034541
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torcheval/default.nix b/pkgs/development/python-modules/torcheval/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +    # mean_squared_error(y_true, y_pred, *, sample_weight=None, ...)
> +    #                                   ^^^
> +    ./0002-sklearn-mse-sample-weight.patch
> +  ];
> +
> +  # README states "Requires Python >= 3.8"
> +  disabled = pythonOlder "3.8";
> +

```suggestion
```
