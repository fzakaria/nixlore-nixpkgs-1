From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: document pkgs.python3packages.toPythonModule
Date: Thu, 15 Aug 2024 09:29:30 +0000
Message-ID: <333450.rc1718184720@nixpkgs.nixlore.dev>
In-Reply-To: <333450.patch.dda6089b372d@nixpkgs.nixlore.dev>
References: <333450@nixpkgs.nixlore.dev> <333450.patch.dda6089b372d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333450#discussion_r1718184720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -61,7 +61,43 @@ let
>  
>    removePythonPrefix = lib.removePrefix namePrefix;
>  
> -  # Convert derivation to a Python module.
> +  /**
> +    A function that takes a Python package and returns a new derivation that can be used as a Python module

```suggestion
    A function that takes any derivation and returns a derivation that is a Python module like buildPythonPackage
```
