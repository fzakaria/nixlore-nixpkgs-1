From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Tue, 18 Feb 2025 20:50:28 +0000
Message-ID: <371541.rc1960572775@nixpkgs.nixlore.dev>
In-Reply-To: <371541.rc1960100833@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev> <371541.rc1960100833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#discussion_r1960572775
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beanquery/default.nix b/pkgs/development/python-modules/beanquery/default.nix
> @@ -9,16 +9,27 @@
>    setuptools,
>    tatsu,
>  }:
> +let
> +  tatsu-lts = tatsu.overrideAttrs (oldAttrs: {

I didn't realize that it's [on PyPI](https://pypi.org/project/TatSu-LTS/). In that case, yes, create a new package.
