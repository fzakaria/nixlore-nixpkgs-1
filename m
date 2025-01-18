From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.marshmallow-sqlalchemy: 1.1.0 -> 1.3.0
Date: Sat, 18 Jan 2025 15:13:46 +0000
Message-ID: <374781.rc1921089810@nixpkgs.nixlore.dev>
In-Reply-To: <374781.patch.06d15b75df5a@nixpkgs.nixlore.dev>
References: <374781@nixpkgs.nixlore.dev> <374781.patch.06d15b75df5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374781#discussion_r1921089810
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marshmallow-sqlalchemy/default.nix b/pkgs/development/python-modules/marshmallow-sqlalchemy/default.nix
> @@ -13,15 +13,15 @@
>  
>  buildPythonPackage rec {
>    pname = "marshmallow-sqlalchemy";
> -  version = "1.1.0";
> +  version = "1.3.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
