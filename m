From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.blis: 0.7.11 -> 1.0.0
Date: Mon, 09 Sep 2024 09:17:45 +0000
Message-ID: <333221.rc1749901621@nixpkgs.nixlore.dev>
In-Reply-To: <333221.rc1737995289@nixpkgs.nixlore.dev>
References: <333221@nixpkgs.nixlore.dev> <333221.rc1737995289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333221#discussion_r1749901621
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blis/default.nix b/pkgs/development/python-modules/blis/default.nix
> @@ -3,46 +3,54 @@
> [...]
>      setuptools
> -    cython_0
> +    cython
> +    numpy
>    ];
> 
> -  propagatedBuildInputs = [ numpy ];
> +  dependencies = [ numpy ];

I agree that cross doesn't work as is. But at least this continues to work if `dependencies ` are unavailable.
