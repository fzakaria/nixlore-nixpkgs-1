From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] djangorestframework: 3.15.1 -> 3.15.2, add support for django 5
Date: Wed, 31 Jul 2024 14:23:41 +0000
Message-ID: <331288.rc1698609559@nixpkgs.nixlore.dev>
In-Reply-To: <331288.patch.d07eb6be1d0e@nixpkgs.nixlore.dev>
References: <331288@nixpkgs.nixlore.dev> <331288.patch.d07eb6be1d0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331288#discussion_r1698609559
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/djangorestframework/default.nix b/pkgs/development/python-modules/djangorestframework/default.nix
> @@ -11,51 +11,56 @@
> [...]
> -  pyyaml,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "djangorestframework";
> -  version = "3.15.1";
> +  version = "3.15.2";
>    format = "setuptools";

Migrate to `pyproject = true` here.
