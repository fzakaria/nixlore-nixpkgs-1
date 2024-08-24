From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] treewide: modernize python packages
Date: Sat, 24 Aug 2024 02:40:13 +0000
Message-ID: <336899.rc1729669592@nixpkgs.nixlore.dev>
In-Reply-To: <336899.patch.9ec9772051c3@nixpkgs.nixlore.dev>
References: <336899@nixpkgs.nixlore.dev> <336899.patch.9ec9772051c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336899#discussion_r1729669592
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snakebite/default.nix b/pkgs/development/python-modules/snakebite/default.nix
> @@ -2,24 +2,27 @@
> [...]
>    pname = "snakebite";
>    version = "2.11.0";
> -  format = "setuptools";
> +  pyproject = true;
>  
>    src = fetchPypi {
>      inherit pname version;
>      sha256 = "085238b4944cb9c658ee62d5794de936ac3d0c337c504b2cc86424a205ae978a";

```suggestion
    hash = "...";
```
