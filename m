From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.slither-analyzer: add pythonImportsCheck and passthru.tests
Date: Mon, 11 Mar 2024 13:32:07 +0000
Message-ID: <294867.rc1519723928@nixpkgs.nixlore.dev>
In-Reply-To: <294867.rc1519364224@nixpkgs.nixlore.dev>
References: <294867@nixpkgs.nixlore.dev> <294867.rc1519364224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294867#discussion_r1519723928
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slither-analyzer/default.nix b/pkgs/development/python-modules/slither-analyzer/default.nix
> @@ -44,9 +46,38 @@ buildPythonPackage rec {
> [...]
> +    "slither.slithir"
> +    "slither.solc_parsing"
> +    "slither.utils"
> +    "slither.visitors"
> +    "slither.vyper_parsing"
> +  ];
> +
>    # No Python tests

Not my beer.
