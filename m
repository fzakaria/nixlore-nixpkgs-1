From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.xsdata: 24.9 -> 24.11
Date: Mon, 04 Nov 2024 04:57:43 +0000
Message-ID: <353475.rc1827194748@nixpkgs.nixlore.dev>
In-Reply-To: <353475.patch.f45134918fdd@nixpkgs.nixlore.dev>
References: <353475@nixpkgs.nixlore.dev> <353475.patch.f45134918fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353475#discussion_r1827194748
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xsdata/default.nix b/pkgs/development/python-modules/xsdata/default.nix
> @@ -19,7 +19,7 @@
>  
>  buildPythonPackage rec {
>    pname = "xsdata";
> -  version = "24.9";
> +  version = "24.11";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
