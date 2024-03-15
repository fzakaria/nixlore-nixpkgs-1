From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spyder: 5.5.1 -> 5.5.3
Date: Fri, 15 Mar 2024 14:49:20 +0000
Message-ID: <295633.rc1526406441@nixpkgs.nixlore.dev>
In-Reply-To: <295633.patch.719631fcf212@nixpkgs.nixlore.dev>
References: <295633@nixpkgs.nixlore.dev> <295633.patch.719631fcf212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295633#discussion_r1526406441
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spyder/default.nix b/pkgs/development/python-modules/spyder/default.nix
> @@ -41,14 +41,14 @@
>  
>  buildPythonPackage rec {
>    pname = "spyder";
> -  version = "5.5.1";
> +  version = "5.5.2";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
and add `setuptools` to `nativeBuildInputs`.
