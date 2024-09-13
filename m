From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pandas-stubs: 2.2.2.240603 -> 2.2.2.240909
Date: Fri, 13 Sep 2024 14:04:36 +0000
Message-ID: <341512.rc1758936988@nixpkgs.nixlore.dev>
In-Reply-To: <341512.patch.1e12eebe2e6a@nixpkgs.nixlore.dev>
References: <341512@nixpkgs.nixlore.dev> <341512.patch.1e12eebe2e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341512#discussion_r1758936988
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas-stubs/default.nix b/pkgs/development/python-modules/pandas-stubs/default.nix
> @@ -35,7 +35,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pandas-stubs";
> -  version = "2.2.2.240603";
> +  version = "2.2.2.240909";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.9";

```suggestion
  disabled = pythonOlder "3.10";
```
https://github.com/pandas-dev/pandas-stubs/blob/fa7e4446d226ee385412186bc3414a3499f42917/pyproject.toml#L31
