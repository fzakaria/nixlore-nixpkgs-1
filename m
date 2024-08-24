From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] treewide: modernize python packages
Date: Sat, 24 Aug 2024 02:38:49 +0000
Message-ID: <336899.rc1729669070@nixpkgs.nixlore.dev>
In-Reply-To: <336899.patch.faf46faec377@nixpkgs.nixlore.dev>
References: <336899@nixpkgs.nixlore.dev> <336899.patch.faf46faec377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336899#discussion_r1729669070
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-raisesregexp/default.nix b/pkgs/development/python-modules/pytest-raisesregexp/default.nix
> @@ -2,31 +2,28 @@
> [...]
>    pname = "pytest-raisesregexp";
>    version = "2.1";
> -  format = "setuptools";
> +  pyproject = true;
>  
>    src = fetchPypi {
>      inherit pname version;
>      sha256 = "b54372494fc1f11388b1b9348aeb36b69609699eb8f46e0e010afc733d78236a";

```suggestion
    hash = "...";
```
