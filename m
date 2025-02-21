From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Fri, 21 Feb 2025 12:42:46 +0000
Message-ID: <371541.rc1965417354@nixpkgs.nixlore.dev>
In-Reply-To: <371541.rc1962338033@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev> <371541.rc1962338033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#discussion_r1965417354
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beanquery/default.nix b/pkgs/development/python-modules/beanquery/default.nix
> @@ -7,18 +7,18 @@
> [...]
> -  tatsu,
> +  tatsu-lts,
>  }:
> -buildPythonPackage rec {
> +buildPythonPackage {
>    pname = "beanquery";
> -  version = "0.1.0";
> +  version = "0.1.0-unstable-2025-01-10";

You can use `substituteInPlace` to replace tatsu with tatsu-lts.
