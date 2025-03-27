From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.flask-limiter: 3.10.1 -> 3.12
Date: Thu, 27 Mar 2025 10:52:53 +0000
Message-ID: <391053.rc2016232145@nixpkgs.nixlore.dev>
In-Reply-To: <391053.patch.b2d3cfadbeb8@nixpkgs.nixlore.dev>
References: <391053@nixpkgs.nixlore.dev> <391053.patch.b2d3cfadbeb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391053#discussion_r2016232145
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-limiter/default.nix b/pkgs/development/python-modules/flask-limiter/default.nix
> @@ -21,7 +21,7 @@
>  
>  buildPythonPackage rec {
>    pname = "flask-limiter";
> -  version = "3.10.1";
> +  version = "3.12";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.9";

```suggestion
  disabled = pythonOlder "3.10";
```
