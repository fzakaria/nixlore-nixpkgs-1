From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.djangorestframework-stubs: 3.15.1 -> 3.15.2
Date: Mon, 16 Dec 2024 15:03:10 +0000
Message-ID: <365547.rc1886974600@nixpkgs.nixlore.dev>
In-Reply-To: <365547.patch.ec16462f08fd@nixpkgs.nixlore.dev>
References: <365547@nixpkgs.nixlore.dev> <365547.patch.ec16462f08fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365547#discussion_r1886974600
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/djangorestframework-stubs/default.nix b/pkgs/development/python-modules/djangorestframework-stubs/default.nix
> @@ -19,16 +19,16 @@
>  
>  buildPythonPackage rec {
>    pname = "djangorestframework-stubs";
> -  version = "3.15.1";
> +  version = "3.15.2";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
