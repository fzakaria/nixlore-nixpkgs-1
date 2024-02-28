From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.ibis-framework: 7.1.0 -> 8.0.0
Date: Wed, 28 Feb 2024 00:54:13 +0000
Message-ID: <288207.rc1505198914@nixpkgs.nixlore.dev>
In-Reply-To: <288207.rc1495126320@nixpkgs.nixlore.dev>
References: <288207@nixpkgs.nixlore.dev> <288207.rc1495126320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288207#discussion_r1505198914
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
> @@ -94,25 +96,24 @@ buildPythonPackage rec {
> [...]
> -  ]
> -  ++ pooch.optional-dependencies.progress
> -  ++ pooch.optional-dependencies.xxhash;
> +  ];
>  
>    nativeCheckInputs = [
>      pytestCheckHook
> +    black

We don't test code quality here. Black is an optional dependency.
