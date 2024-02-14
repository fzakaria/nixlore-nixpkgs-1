From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.vector: 1.1.1.post1 -> 1.2.0
Date: Wed, 14 Feb 2024 01:09:03 +0000
Message-ID: <288487.rc1488773056@nixpkgs.nixlore.dev>
In-Reply-To: <288487.patch.c42320b5ef87@nixpkgs.nixlore.dev>
References: <288487@nixpkgs.nixlore.dev> <288487.patch.c42320b5ef87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288487#discussion_r1488773056
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vector/default.nix b/pkgs/development/python-modules/vector/default.nix
> @@ -15,14 +15,14 @@
>  
>  buildPythonPackage rec {
>    pname = "vector";
> -  version = "1.1.1.post1";
> +  version = "1.2.0";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
