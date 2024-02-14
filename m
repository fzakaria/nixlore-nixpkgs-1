From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ffmpy: 0.3.1 -> 0.3.2
Date: Wed, 14 Feb 2024 00:19:13 +0000
Message-ID: <288619.rc1488745551@nixpkgs.nixlore.dev>
In-Reply-To: <288619.patch.91e48d0d357e@nixpkgs.nixlore.dev>
References: <288619@nixpkgs.nixlore.dev> <288619.patch.91e48d0d357e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288619#discussion_r1488745551
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffmpy/default.nix b/pkgs/development/python-modules/ffmpy/default.nix
> @@ -9,7 +9,7 @@
>  
>  buildPythonPackage rec {
>    pname = "ffmpy";
> -  version = "0.3.1";
> +  version = "0.3.2";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
and add `setuptools` to `nativeBuildInputs`
