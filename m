From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.python-utils: 3.9.0 -> 3.9.1
Date: Thu, 12 Dec 2024 14:42:30 +0000
Message-ID: <364457.rc1882279884@nixpkgs.nixlore.dev>
In-Reply-To: <364457.patch.61414276b0fb@nixpkgs.nixlore.dev>
References: <364457@nixpkgs.nixlore.dev> <364457.patch.61414276b0fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364457#discussion_r1882279884
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-utils/default.nix b/pkgs/development/python-modules/python-utils/default.nix
> @@ -12,16 +12,16 @@
>  
>  buildPythonPackage rec {
>    pname = "python-utils";
> -  version = "3.9.0";
> +  version = "3.9.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
