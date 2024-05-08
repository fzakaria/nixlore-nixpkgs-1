From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pysigma-backend-opensearch: 1.0.1 -> 1.0.2
Date: Wed, 08 May 2024 09:06:13 +0000
Message-ID: <310047.rc1593693428@nixpkgs.nixlore.dev>
In-Reply-To: <310047.patch.6d4eb100e283@nixpkgs.nixlore.dev>
References: <310047@nixpkgs.nixlore.dev> <310047.patch.6d4eb100e283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310047#discussion_r1593693428
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysigma-backend-opensearch/default.nix b/pkgs/development/python-modules/pysigma-backend-opensearch/default.nix
> @@ -21,24 +22,21 @@ buildPythonPackage rec {
> [...]
> -  ];
> +  pythonRelaxDeps = [ "pysigma" ];
>  
> -  nativeBuildInputs = [
> -    poetry-core
> -    pythonRelaxDepsHook
> -  ];
> +  build-syste = [ poetry-core ];

```suggestion
  build-system = [ poetry-core ];
```
