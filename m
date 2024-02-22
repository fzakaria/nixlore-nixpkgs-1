From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gaphor: 2.8.2 -> 2.23.2
Date: Thu, 22 Feb 2024 19:48:47 +0000
Message-ID: <283526.rc1499855249@nixpkgs.nixlore.dev>
In-Reply-To: <283526.patch.84f42ae04790@nixpkgs.nixlore.dev>
References: <283526@nixpkgs.nixlore.dev> <283526.patch.84f42ae04790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283526#discussion_r1499855249
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/better-exceptions/default.nix b/pkgs/development/python-modules/better-exceptions/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  disabledTests = [
> +    # TypeError: unsupported operand type(s) for +: 'int' and 'str'
> +    "test_add"
> +  ];
> +
> +  # Some check files need to be disabled because of various errors, same with some tests.
> +  # After disabling and running the build, no tests are collected
> +  doCheck = false;

Then we can remove the above disabled tests, right?
