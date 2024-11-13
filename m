From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.brian2: fix build
Date: Wed, 13 Nov 2024 19:15:56 +0000
Message-ID: <355662.rc1841030072@nixpkgs.nixlore.dev>
In-Reply-To: <355662.patch.f70f1c7be0c7@nixpkgs.nixlore.dev>
References: <355662@nixpkgs.nixlore.dev> <355662.patch.f70f1c7be0c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355662#discussion_r1841030072
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brian2/default.nix b/pkgs/development/python-modules/brian2/default.nix
> @@ -4,13 +4,16 @@
> [...]
> -  numpy,
> +  numpy_2,
>    pyparsing,
>    setuptools,
>    sympy,
>    pytest,
>    pytest-xdist,
> +  setuptools_scm,

```suggestion
  setuptools-scm,
```
