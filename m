From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytr: 0.3.1 -> 0.4.1; python312Packages.hatch-babel: init at 0.1.2
Date: Mon, 03 Mar 2025 18:15:25 +0000
Message-ID: <384298.rc1977965870@nixpkgs.nixlore.dev>
In-Reply-To: <384298.patch.9eb38166a742@nixpkgs.nixlore.dev>
References: <384298@nixpkgs.nixlore.dev> <384298.patch.9eb38166a742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384298#discussion_r1977965870
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pytr/package.nix b/pkgs/by-name/py/pytr/package.nix
> @@ -8,20 +8,17 @@
> [...]
> +    hash = "sha256-uWG8q6H6q54v3Iq5LOkr7zi5rds+y13O0ai9R9QySdI=";
>    };
>  
> -  build-system = with python3Packages; [
> -    babel
> -    setuptools
> -  ];
> +  build-system = with python3Packages; [ hatch-babel ];

https://github.com/pytr-org/pytr/blob/master/pyproject.toml#L2
