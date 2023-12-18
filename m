From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.auth0-python: 4.6.1 -> 4.7.0
Date: Mon, 18 Dec 2023 15:30:38 +0000
Message-ID: <275178.rc1430310353@nixpkgs.nixlore.dev>
In-Reply-To: <275178.patch.59302f4a91eb@nixpkgs.nixlore.dev>
References: <275178@nixpkgs.nixlore.dev> <275178.patch.59302f4a91eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275178#discussion_r1430310353
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/auth0-python/default.nix b/pkgs/development/python-modules/auth0-python/default.nix
> @@ -15,7 +15,7 @@
>  
>  buildPythonPackage rec {
>    pname = "auth0-python";
> -  version = "4.6.1";
> +  version = "4.7.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
