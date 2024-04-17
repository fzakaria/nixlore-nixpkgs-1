From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.soco: 0.30.2 -> 0.30.3
Date: Wed, 17 Apr 2024 03:42:11 +0000
Message-ID: <304156.rc1568174532@nixpkgs.nixlore.dev>
In-Reply-To: <304156.patch.55177c456768@nixpkgs.nixlore.dev>
References: <304156@nixpkgs.nixlore.dev> <304156.patch.55177c456768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304156#discussion_r1568174532
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/soco/default.nix b/pkgs/development/python-modules/soco/default.nix
> @@ -16,7 +16,7 @@
>  
>  buildPythonPackage rec {
>    pname = "soco";
> -  version = "0.30.2";
> +  version = "0.30.3";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
and add `setuptools` to `build-system`
