From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.apispec: 6.6.1 -> 6.8.0
Date: Fri, 06 Dec 2024 14:57:04 +0000
Message-ID: <362381.rc1873470339@nixpkgs.nixlore.dev>
In-Reply-To: <362381.patch.76fe7e071a78@nixpkgs.nixlore.dev>
References: <362381@nixpkgs.nixlore.dev> <362381.patch.76fe7e071a78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362381#discussion_r1873470339
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apispec/default.nix b/pkgs/development/python-modules/apispec/default.nix
> @@ -15,14 +15,14 @@
>  
>  buildPythonPackage rec {
>    pname = "apispec";
> -  version = "6.6.1";
> +  version = "6.8.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
