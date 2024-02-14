From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.aiowebostv: 0.3.3 -> 0.4.0
Date: Wed, 14 Feb 2024 00:29:35 +0000
Message-ID: <288555.rc1488751845@nixpkgs.nixlore.dev>
In-Reply-To: <288555.patch.703691abb247@nixpkgs.nixlore.dev>
References: <288555@nixpkgs.nixlore.dev> <288555.patch.703691abb247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288555#discussion_r1488751845
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiowebostv/default.nix b/pkgs/development/python-modules/aiowebostv/default.nix
> @@ -7,7 +7,7 @@
>  
>  buildPythonPackage rec {
>    pname = "aiowebostv";
> -  version = "0.3.3";
> +  version = "0.4.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
