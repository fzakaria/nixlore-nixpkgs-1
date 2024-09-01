From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.python-bsblan: 0.5.18 -> 0.6.2
Date: Sun, 01 Sep 2024 05:38:33 +0000
Message-ID: <333892.rc1739978380@nixpkgs.nixlore.dev>
In-Reply-To: <333892.patch.44e4f595340e@nixpkgs.nixlore.dev>
References: <333892@nixpkgs.nixlore.dev> <333892.patch.44e4f595340e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333892#discussion_r1739978380
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-bsblan/default.nix b/pkgs/development/python-modules/python-bsblan/default.nix
> @@ -17,33 +18,35 @@
> [...]
> -    hash = "sha256-SJUIJhsVn4LZiUx9h3Q2uWoeaQiKoIRrijTfPgCHnAA=";
> +    hash = "sha256-cYejmip3bfMOQnm8xbxGeQpD6JRjSNHob6nA0eDHXAE=";
>    };
>  
>    postPatch = ''
>      substituteInPlace pyproject.toml \
> -      --replace 'version = "0.0.0"' 'version = "${version}"' \
>        --replace "--cov" ""

Use `pytest-cov-stub` instead.
