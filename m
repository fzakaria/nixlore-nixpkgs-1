From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.colcon-cargo: init at 0.1.3
Date: Tue, 22 Apr 2025 16:23:56 +0000
Message-ID: <397298.rc2054452610@nixpkgs.nixlore.dev>
In-Reply-To: <397298.patch.89834ea370e4@nixpkgs.nixlore.dev>
References: <397298@nixpkgs.nixlore.dev> <397298.patch.89834ea370e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397298#discussion_r2054452610
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-cargo/default.nix b/pkgs/development/python-modules/colcon-cargo/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    cargo
> +    rustfmt
> +  ];
> +
> +  disabledTestPaths = [
> +    # Skip the linter and spell check tests that require additional dependencies
> +    "test/test_flake8.py"
> +    "test/test_spell_check.py"

Let's get your `scspell` PR merged, then you can updated the `disabledTestPath` arrays here?
