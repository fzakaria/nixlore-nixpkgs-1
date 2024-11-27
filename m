From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dask-awkward: 2024.9.0 -> 2024.11.0
Date: Wed, 27 Nov 2024 13:50:03 +0000
Message-ID: <359517.rc1860698619@nixpkgs.nixlore.dev>
In-Reply-To: <359517.rc1860387069@nixpkgs.nixlore.dev>
References: <359517@nixpkgs.nixlore.dev> <359517.rc1860387069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359517#discussion_r1860698619
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-awkward/default.nix b/pkgs/development/python-modules/dask-awkward/default.nix
> @@ -27,7 +27,7 @@
>  
>  buildPythonPackage rec {
>    pname = "dask-awkward";
> -  version = "2024.9.0";
> +  version = "2024.11.0";

Triple checked:
```
❯ nix-prefetch-github dask-contrib dask-awkward --rev 2024.11.0
{
    "owner": "dask-contrib",
    "repo": "dask-awkward",
    "rev": "f5b370224646d6fee14826475f052888c9bb142d",
    "hash": "sha256-4CwixPj0bJHVjnwZ7fPkRdiDHs8/IzvNlwSPynXvcAo="
}
```
