From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Wed, 19 Feb 2025 14:46:42 +0000
Message-ID: <371541.rc1961819436@nixpkgs.nixlore.dev>
In-Reply-To: <371541.rc1960662739@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev> <371541.rc1960662739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#discussion_r1961819436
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
> +  version = "0.2.0-unstable-2025-01-10";

Is there a 0.2.0?
