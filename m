From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.launchpadlib: 1.11.0 -> 2.0.0
Date: Wed, 24 Jul 2024 15:55:29 +0000
Message-ID: <328555.rc1690066667@nixpkgs.nixlore.dev>
In-Reply-To: <328555.patch.028f21f06d42@nixpkgs.nixlore.dev>
References: <328555@nixpkgs.nixlore.dev> <328555.patch.028f21f06d42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328555#discussion_r1690066667
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/launchpadlib/default.nix b/pkgs/development/python-modules/launchpadlib/default.nix
> @@ -16,12 +16,12 @@
>  
>  buildPythonPackage rec {
>    pname = "launchpadlib";
> -  version = "1.11.0";
> +  version = "2.0.0";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
