From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.linien-common: fix build
Date: Fri, 13 Sep 2024 10:38:46 +0000
Message-ID: <341388.rc1758631965@nixpkgs.nixlore.dev>
In-Reply-To: <341388.patch.4c44f40cebf2@nixpkgs.nixlore.dev>
References: <341388@nixpkgs.nixlore.dev> <341388.patch.4c44f40cebf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341388#discussion_r1758631965
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/linien-common/tests.nix b/pkgs/development/python-modules/linien-common/tests.nix
> @@ -1,26 +1,44 @@
> [...]
> +  disabledTestPaths = [
> +    "tests/test_algorithm_selection.py"
> +    "tests/test_approacher.py"
> +    "tests/test_optimizer_engines.py"
> +    "tests/test_optimizer_utils.py"
> +    "tests/test_robust_autolock.py"
> +    "tests/test_simple_autolock_cpu.py"
> +  ];

Can we add a few comments here? Is upstream aware of these failures? I'm in good contatct with him although although I don't use this package regularly, so I'd like them to know about this.
