From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bdsim: init at 1.1.1
Date: Thu, 25 Jul 2024 09:45:22 +0000
Message-ID: <321910.rc1691160194@nixpkgs.nixlore.dev>
In-Reply-To: <321910.patch.5645ed1b6b20@nixpkgs.nixlore.dev>
References: <321910@nixpkgs.nixlore.dev> <321910.patch.5645ed1b6b20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321910#discussion_r1691160194
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bdsim/default.nix b/pkgs/development/python-modules/bdsim/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    dev = [
> +      coverage
> +      flake8
> +      pytest
> +      pytest-timeout
> +      pytest-xvfb
> +      sympy
> +    ];

```suggestion
```
Since `dev` is a package set for the developer, we don't need to add it.
