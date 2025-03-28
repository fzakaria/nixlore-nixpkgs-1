From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.litemapy: 0.7.2b0 -> 0.10.0b0
Date: Fri, 28 Mar 2025 01:42:01 +0000
Message-ID: <392583.rc2017795422@nixpkgs.nixlore.dev>
In-Reply-To: <392583.rc2009455840@nixpkgs.nixlore.dev>
References: <392583@nixpkgs.nixlore.dev> <392583.rc2009455840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392583#discussion_r2017795422
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/litemapy/default.nix b/pkgs/development/python-modules/litemapy/default.nix
> @@ -3,21 +3,25 @@
> [...]
> +  typing-extensions,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "litemapy";
> -  version = "0.7.2b0";
> +  version = "0.10.0b0";
>    format = "setuptools";

alright, i stand corrected according to [buildPythonPackage](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-function-buildpythonpackage-function).
I will use
```nix
pyproject = true;
build-system = [ setuptools ];
```
