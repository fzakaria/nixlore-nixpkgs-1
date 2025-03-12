From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.textual: 1.0.0 -> 2.1.2
Date: Wed, 12 Mar 2025 16:47:31 +0000
Message-ID: <382551.rc1991905724@nixpkgs.nixlore.dev>
In-Reply-To: <382551.patch.8ccf4d5aaee1@nixpkgs.nixlore.dev>
References: <382551@nixpkgs.nixlore.dev> <382551.patch.8ccf4d5aaee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382551#discussion_r1991905724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual-autocomplete/default.nix b/pkgs/development/python-modules/textual-autocomplete/default.nix
> @@ -36,6 +33,9 @@ python3.pkgs.buildPythonPackage rec {
> [...]
>    ];
>  
> +  # No tests in the Pypi archive
> +  doCheck = false;
> +
>    meta = {
>      description = "Python library that provides autocomplete capabilities to textual";
>      homepage = "https://pypi.org/project/textual-autocomplete";

```suggestion
    homepage = "https://github.com/darrenburns/textual-autocomplete";
```
