From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312packages.paramz: drop nose dependency
Date: Sat, 17 Aug 2024 19:17:15 +0000
Message-ID: <330865.rc1720821046@nixpkgs.nixlore.dev>
In-Reply-To: <330865.rc1697417415@nixpkgs.nixlore.dev>
References: <330865@nixpkgs.nixlore.dev> <330865.rc1697417415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330865#discussion_r1720821046
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paramz/default.nix b/pkgs/development/python-modules/paramz/default.nix
> @@ -33,20 +34,38 @@ buildPythonPackage rec {
> [...]
> +    "paramz/tests/index_operations_tests.py"
> +    "paramz/tests/init_tests.py"
> +    "paramz/tests/lists_and_dicts_tests.py"
> +    "paramz/tests/model_tests.py"
> +    "paramz/tests/observable_tests.py"
> +    "paramz/tests/parameterized_tests.py"
> +    "paramz/tests/pickle_tests.py"
> +    "paramz/tests/verbose_optimize_tests.py"

no :<
```
no tests ran in 0.01s 
```
