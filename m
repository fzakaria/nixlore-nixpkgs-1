From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.msgraph-core: 1.1.7 -> 1.2.0
Date: Sat, 25 Jan 2025 12:39:55 +0000
Message-ID: <376631.rc1929536033@nixpkgs.nixlore.dev>
In-Reply-To: <376631.patch.01f922d0cc11@nixpkgs.nixlore.dev>
References: <376631@nixpkgs.nixlore.dev> <376631.patch.01f922d0cc11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376631#discussion_r1929536033
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/msgraph-core/default.nix b/pkgs/development/python-modules/msgraph-core/default.nix
> @@ -17,7 +17,7 @@
>  
>  buildPythonPackage rec {
>    pname = "msgraph-core";
> -  version = "1.1.7";
> +  version = "1.2.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
