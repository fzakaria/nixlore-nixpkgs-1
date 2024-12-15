From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pdoc: 15.0.0 -> 15.0.1
Date: Sun, 15 Dec 2024 23:40:54 +0000
Message-ID: <365453.rc1885949071@nixpkgs.nixlore.dev>
In-Reply-To: <365453.patch.f9883d977a91@nixpkgs.nixlore.dev>
References: <365453@nixpkgs.nixlore.dev> <365453.patch.f9883d977a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365453#discussion_r1885949071
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdoc/default.nix b/pkgs/development/python-modules/pdoc/default.nix
> @@ -24,7 +24,7 @@ buildPythonPackage rec {
>      owner = "mitmproxy";
>      repo = "pdoc";
>      rev = "v${version}";
> -    hash = "sha256-6XEcHhaKkxY/FU748f+OsTcSgrM4iQTmJAL8rJ3EqnY=";
> +    hash = "sha256-HDrDGnK557EWbBQtsvDzTst3oV0NjLRm4ilXaxd6/j8=";
>    };
>  
>    nativeBuildInputs = [ setuptools ];

```suggestion
  build-system = [ setuptools ];
```
