From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.marshmallow-sqlalchemy: 0.29.0 -> 0.30.0
Date: Tue, 09 Jan 2024 17:51:11 +0000
Message-ID: <279735.rc1446421561@nixpkgs.nixlore.dev>
In-Reply-To: <279735.patch.7dc884f96ab7@nixpkgs.nixlore.dev>
References: <279735@nixpkgs.nixlore.dev> <279735.patch.7dc884f96ab7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279735#discussion_r1446421561
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marshmallow-sqlalchemy/default.nix b/pkgs/development/python-modules/marshmallow-sqlalchemy/default.nix
> @@ -11,14 +11,14 @@
>  
>  buildPythonPackage rec {
>    pname = "marshmallow-sqlalchemy";
> -  version = "0.29.0";
> +  version = "0.30.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
