From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix slither-analyzer by upgrading its python dependencies | slither-analyzer: 0.10.1 -> 0.10.2
Date: Sun, 24 Mar 2024 18:20:15 +0000
Message-ID: <298687.rc1536875137@nixpkgs.nixlore.dev>
In-Reply-To: <298687.patch.ae93076f570e@nixpkgs.nixlore.dev>
References: <298687@nixpkgs.nixlore.dev> <298687.patch.ae93076f570e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298687#discussion_r1536875137
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rlp/default.nix b/pkgs/development/python-modules/rlp/default.nix
> @@ -8,16 +9,20 @@
> [...]
>  
> +  nativeBuildInputs = [
> +    setuptools-scm
> +  ];
> +
>    postPatch = ''
>      substituteInPlace setup.py \
>        --replace "'setuptools-markdown'" ""

can be removed
