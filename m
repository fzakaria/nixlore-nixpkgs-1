From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: modernize Python package pytest flags and move away from `pytestFlagsArray`
Date: Mon, 14 Jul 2025 17:04:11 +0000
Message-ID: <424782.rc2205402643@nixpkgs.nixlore.dev>
In-Reply-To: <424782.rc2203362603@nixpkgs.nixlore.dev>
References: <424782@nixpkgs.nixlore.dev> <424782.rc2203362603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424782#discussion_r2205402643
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graspologic/default.nix b/pkgs/development/python-modules/graspologic/default.nix
> @@ -73,17 +73,21 @@ buildPythonPackage rec {
> [...]
> +    "docs"
> +
>      # SIGABRT
>      "tests/test_plot.py"
>      "tests/test_plot_matrix.py"
> +
> +    "tests/test_sklearn.py"
>    ];

No. Addressed.
