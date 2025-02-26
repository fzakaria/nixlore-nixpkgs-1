From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.db-dtypes: 1.3.1 -> 1.4.2
Date: Wed, 26 Feb 2025 16:11:51 +0000
Message-ID: <376476.rc1971903625@nixpkgs.nixlore.dev>
In-Reply-To: <376476.patch.fb56f0fa3bae@nixpkgs.nixlore.dev>
References: <376476@nixpkgs.nixlore.dev> <376476.patch.fb56f0fa3bae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376476#discussion_r1971903625
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/db-dtypes/default.nix b/pkgs/development/python-modules/db-dtypes/default.nix
> @@ -13,7 +13,7 @@
>  
>  buildPythonPackage rec {
>    pname = "db-dtypes";
> -  version = "1.3.1";
> +  version = "1.4.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
