From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: document pkgs.python3packages.toPythonModule
Date: Tue, 13 Aug 2024 17:24:27 +0000
Message-ID: <333450.rc1715664208@nixpkgs.nixlore.dev>
In-Reply-To: <333450.patch.dda6089b372d@nixpkgs.nixlore.dev>
References: <333450@nixpkgs.nixlore.dev> <333450.patch.dda6089b372d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333450#discussion_r1715664208
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -13,72 +14,127 @@ let
> [...]
>  
>    removePythonPrefix = lib.removePrefix namePrefix;
>  
> -  # Convert derivation to a Python module.
> -  toPythonModule = drv:
> -    drv.overrideAttrs( oldAttrs: {
> +  /**
> +    A function that takes a python package and returns a new derivation that can be used as a python module

```suggestion
    A function that takes a Python package and returns a new derivation that can be used as a Python module
```

Please use the upstream spelling (and capitalisation) of project names.
