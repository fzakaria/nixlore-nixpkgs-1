From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mlxtend: 0.23.1 -> 0.23.2
Date: Fri, 15 Nov 2024 12:33:17 +0000
Message-ID: <355306.rc1843696417@nixpkgs.nixlore.dev>
In-Reply-To: <355306.patch.2c60aa206cec@nixpkgs.nixlore.dev>
References: <355306@nixpkgs.nixlore.dev> <355306.patch.2c60aa206cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355306#discussion_r1843696417
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlxtend/default.nix b/pkgs/development/python-modules/mlxtend/default.nix
> @@ -24,12 +24,12 @@ buildPythonPackage rec {
>      owner = "rasbt";
>      repo = pname;
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-FlP6UqX/Ejk9c3Enm0EJ0xqy7iOhDlFqjWWxd4VIczQ=";
> +    hash = "sha256-zkHc7jARGQf2YzQb1d2u/wKgqAAXk+WdNnu0cKvIAvQ=";
>    };
>  
>    nativeBuildInputs = [ setuptools ];

```suggestion
  build-system = [ setuptools ];
```
