From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.aiowebostv: 0.6.2 -> 0.7.1
Date: Sun, 02 Mar 2025 20:12:25 +0000
Message-ID: <385188.rc1976706310@nixpkgs.nixlore.dev>
In-Reply-To: <385188.patch.1fd4fe3f9604@nixpkgs.nixlore.dev>
References: <385188@nixpkgs.nixlore.dev> <385188.patch.1fd4fe3f9604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385188#discussion_r1976706310
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiowebostv/default.nix b/pkgs/development/python-modules/aiowebostv/default.nix
> @@ -9,7 +9,7 @@
>  
>  buildPythonPackage rec {
>    pname = "aiowebostv";
> -  version = "0.6.2";
> +  version = "0.7.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.9";

```suggestion
  disabled = pythonOlder "3.11";
```
or remove
