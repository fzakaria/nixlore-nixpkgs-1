From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.paver/nose: remove nose and modernize
Date: Tue, 06 Aug 2024 05:14:21 +0000
Message-ID: <330858.rc1704919430@nixpkgs.nixlore.dev>
In-Reply-To: <330858.patch.19746f90d9cf@nixpkgs.nixlore.dev>
References: <330858@nixpkgs.nixlore.dev> <330858.patch.19746f90d9cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330858#discussion_r1704919430
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paver/default.nix b/pkgs/development/python-modules/paver/default.nix
> @@ -24,21 +24,24 @@ buildPythonPackage rec {
>      hash = "sha256-0+ZJiIFIWrdQ7+QMUniYKpNDvGJ+E3sRrc7WJ3GTCMc=";
>    };
>  
> +  build-system = [ setuptools ];
> +
>    propagatedBuildInputs = [ six ];

```suggestion
  dependencies = [ six ];
```
