From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.bluecurrent-api: 1.2.1 -> 1.2.3
Date: Sat, 23 Mar 2024 20:57:15 +0000
Message-ID: <298368.rc1536691512@nixpkgs.nixlore.dev>
In-Reply-To: <298368.patch.2ce562757c95@nixpkgs.nixlore.dev>
References: <298368@nixpkgs.nixlore.dev> <298368.patch.2ce562757c95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298368#discussion_r1536691512
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bluecurrent-api/default.nix b/pkgs/development/python-modules/bluecurrent-api/default.nix
> @@ -13,14 +13,14 @@
>  
>  buildPythonPackage rec {
>    pname = "bluecurrent-api";
> -  version = "1.2.1";
> +  version = "1.2.3";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.9";

```suggestion
  disabled = pythonOlder "3.11";
```
