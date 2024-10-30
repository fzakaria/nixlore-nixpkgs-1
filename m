From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyphen: 0.16.0 -> 0.17.0
Date: Wed, 30 Oct 2024 13:16:14 +0000
Message-ID: <352152.rc1822602699@nixpkgs.nixlore.dev>
In-Reply-To: <352152.patch.7652fcf8b9e8@nixpkgs.nixlore.dev>
References: <352152@nixpkgs.nixlore.dev> <352152.patch.7652fcf8b9e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352152#discussion_r1822602699
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyphen/default.nix b/pkgs/development/python-modules/pyphen/default.nix
> @@ -9,14 +9,14 @@
>  
>  buildPythonPackage rec {
>    pname = "pyphen";
> -  version = "0.16.0";
> +  version = "0.17.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
