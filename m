From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.reolink-aio: 0.9.8 -> 0.9.9
Date: Thu, 19 Sep 2024 19:49:59 +0000
Message-ID: <343095.rc1767515404@nixpkgs.nixlore.dev>
In-Reply-To: <343095.patch.bdf29fe4f8ea@nixpkgs.nixlore.dev>
References: <343095@nixpkgs.nixlore.dev> <343095.patch.bdf29fe4f8ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343095#discussion_r1767515404
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reolink-aio/default.nix b/pkgs/development/python-modules/reolink-aio/default.nix
> @@ -12,7 +12,7 @@
>  
>  buildPythonPackage rec {
>    pname = "reolink-aio";
> -  version = "0.9.8";
> +  version = "0.9.9";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.9";

```suggestion
  disabled = pythonOlder "3.10";
```
