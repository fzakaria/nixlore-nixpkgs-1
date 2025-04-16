From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.awscrt: refactor
Date: Wed, 16 Apr 2025 02:59:43 +0000
Message-ID: <398933.rc2045913800@nixpkgs.nixlore.dev>
In-Reply-To: <398933.patch.707c48c1b3c0@nixpkgs.nixlore.dev>
References: <398933@nixpkgs.nixlore.dev> <398933.patch.707c48c1b3c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398933#discussion_r2045913800
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awscrt/default.nix b/pkgs/development/python-modules/awscrt/default.nix
> @@ -12,14 +12,14 @@
>  
>  buildPythonPackage rec {
>    pname = "awscrt";
> -  version = "0.25.7";
> +  version = "0.26.1";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
