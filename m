From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.flask-marshmallow: 1.2.1 -> 1.3.0
Date: Sun, 12 Jan 2025 15:48:54 +0000
Message-ID: <373155.rc1912480389@nixpkgs.nixlore.dev>
In-Reply-To: <373155.patch.318850fcd7b9@nixpkgs.nixlore.dev>
References: <373155@nixpkgs.nixlore.dev> <373155.patch.318850fcd7b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373155#discussion_r1912480389
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-marshmallow/default.nix b/pkgs/development/python-modules/flask-marshmallow/default.nix
> @@ -13,7 +13,7 @@
>  
>  buildPythonPackage rec {
>    pname = "flask-marshmallow";
> -  version = "1.2.1";
> +  version = "1.3.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
