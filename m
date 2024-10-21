From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.xknx: 3.2.0 -> 3.3.0
Date: Mon, 21 Oct 2024 06:41:21 +0000
Message-ID: <350154.rc1808184820@nixpkgs.nixlore.dev>
In-Reply-To: <350154.patch.3cbc083f720f@nixpkgs.nixlore.dev>
References: <350154@nixpkgs.nixlore.dev> <350154.patch.3cbc083f720f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350154#discussion_r1808184820
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xknx/default.nix b/pkgs/development/python-modules/xknx/default.nix
> @@ -14,7 +14,7 @@
>  
>  buildPythonPackage rec {
>    pname = "xknx";
> -  version = "3.2.0";
> +  version = "3.3.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.10";
```
