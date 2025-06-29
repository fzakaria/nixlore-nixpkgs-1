From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.optuna-dashboard: init at 0.18.0
Date: Sun, 29 Jun 2025 00:44:09 +0000
Message-ID: <417487.rc2173562221@nixpkgs.nixlore.dev>
In-Reply-To: <417487.patch.830188f8b5bc@nixpkgs.nixlore.dev>
References: <417487@nixpkgs.nixlore.dev> <417487.patch.830188f8b5bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417487#discussion_r2173562221
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/optuna-dashboard/default.nix b/pkgs/development/python-modules/optuna-dashboard/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    "e2e_tests/test_dashboard/visual_regression_test.py"
> +    "e2e_tests/test_standalone/test_study_list.py"
> +  ];
> +
> +  pythonImportsCheck = [ "optuna_dashboard" ];
> +
> +  meta = {
> +    description = "Real-time Web Dashboard for Optuna.";

```suggestion
    description = "Real-time Web Dashboard for Optuna";
```
