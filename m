From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sklearn-compat: init at 0.1.3, python3packages.imbalanced-learn: fix build
Date: Sun, 11 May 2025 03:31:58 +0000
Message-ID: <392405.rc2083386296@nixpkgs.nixlore.dev>
In-Reply-To: <392405.rc2083386065@nixpkgs.nixlore.dev>
References: <392405@nixpkgs.nixlore.dev> <392405.rc2083386065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392405#discussion_r2083386296
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sklearn-compat/default.nix b/pkgs/development/python-modules/sklearn-compat/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    "sklearn_compat"
> +  ];
> +
> +  meta = {
> +    description = "Ease multi-version support for scikit-learn compatible library";
> +    homepage = "https://github.com/sklearn-compat/sklearn-compat";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ doronbehar ];

Must be from the initial cherry-pick, I think the reference got lost during the rebase
