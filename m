From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bite-parser: 0.2.4 -> 0.2.5
Date: Sun, 27 Oct 2024 15:41:46 +0000
Message-ID: <351686.rc1818127138@nixpkgs.nixlore.dev>
In-Reply-To: <351686.patch.c7d00bca5ea1@nixpkgs.nixlore.dev>
References: <351686@nixpkgs.nixlore.dev> <351686.patch.c7d00bca5ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351686#discussion_r1818127138
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bite-parser/default.nix b/pkgs/development/python-modules/bite-parser/default.nix
> @@ -19,7 +19,7 @@ buildPythonPackage rec {
>    src = fetchPypi {
>      pname = "bite_parser";
>      inherit version;
> -    hash = "sha256-Uq2FDoo5gztMRqtdkKYX0RULhjFgy+DeujC6BTZ3CZI=";
> +    hash = "sha256-ROGVhvCZUBo0PqNRQWnQ++Sug6LZe6kgw4SSzf+7QqE=";
>    };
>  
>    nativeBuildInputs = [ poetry-core ];

```suggestion
  build-system = [ poetry-core ];
```
