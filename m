From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gremlinpython: 3.6.4 -> 3.7.1
Date: Sat, 10 Feb 2024 16:49:14 +0000
Message-ID: <268309.rc1485197316@nixpkgs.nixlore.dev>
In-Reply-To: <268309.rc1485168578@nixpkgs.nixlore.dev>
References: <268309@nixpkgs.nixlore.dev> <268309.rc1485168578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268309#discussion_r1485197316
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gremlinpython/default.nix b/pkgs/development/python-modules/gremlinpython/default.nix
> @@ -53,26 +56,40 @@ buildPythonPackage rec {
> [...]
> +      "test_transaction_rollback"
> +      "test_transaction_no_begin"
> +      "test_multi_commit_transaction"
> +      "test_multi_rollback_transaction"
> +      "test_multi_commit_and_rollback"
> +      "test_transaction_close_tx"
> +      "test_transaction_close_tx_from_parent"
> +    ];

It does, but there are similarly named tests in different files which I'd rather avoid disabling too.
