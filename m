From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytr: 0.3.1 -> 0.4.1; python312Packages.hatch-babel: init at 0.1.2
Date: Mon, 03 Mar 2025 17:38:48 +0000
Message-ID: <384298.rc1977918358@nixpkgs.nixlore.dev>
In-Reply-To: <384298.patch.9eb38166a742@nixpkgs.nixlore.dev>
References: <384298@nixpkgs.nixlore.dev> <384298.patch.9eb38166a742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384298#discussion_r1977918358
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pytr/package.nix b/pkgs/by-name/py/pytr/package.nix
> @@ -36,7 +37,7 @@ python3Packages.buildPythonApplication rec {
>      websockets
>    ];
>  
> -  nativeBuildInputs = [ installShellFiles ];
> +  nativeBuildInputs = [ installShellFiles ] ++ (with python3Packages; [ hatch-babel ]);

```suggestion
  nativeBuildInputs = [ installShellFiles ];
```
