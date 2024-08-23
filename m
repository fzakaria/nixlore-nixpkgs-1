From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.iterfzf: init at 1.4.0.51.0, python312Packages.typer-shell: init at 0.1.9
Date: Fri, 23 Aug 2024 23:05:41 +0000
Message-ID: <316853.rc1729591492@nixpkgs.nixlore.dev>
In-Reply-To: <316853.patch.97904031e20e@nixpkgs.nixlore.dev>
References: <316853@nixpkgs.nixlore.dev> <316853.patch.97904031e20e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316853#discussion_r1729591492
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/iterfzf/default.nix b/pkgs/development/python-modules/iterfzf/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  build-system = [
> +    flit-core
> +    setuptools
> +    packaging
> +  ];
> +
> +  dependencies = [ fzf ];

This shouldn't be propagated. Instead, the source code should be patch and the path to fzf hardcoded.
