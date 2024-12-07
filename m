From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Sat, 07 Dec 2024 13:59:59 +0000
Message-ID: <320783.rc1874478657@nixpkgs.nixlore.dev>
In-Reply-To: <320783.rc1874116482@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.rc1874116482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1874478657
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
> @@ -0,0 +1,162 @@
> [...]
> +              py_limited_api=True,
> +            )
> +          ],
> +        )
> +      '')
> +      (writeTextDir "pyproject.toml" ''
> +        [build-system]
> +        requires = ["setuptools>=42", "wheel"]

I agree, I doubt that we need any version constraint here since we are tied with the one provided by the current version of python we are building for.

I removed it, I will push it shortly.
