From: "tsheinen" <tsheinen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cvc5: add python package
Date: Wed, 22 May 2024 00:37:43 +0000
Message-ID: <311171.rc1609106511@nixpkgs.nixlore.dev>
In-Reply-To: <311171.rc1608866522@nixpkgs.nixlore.dev>
References: <311171@nixpkgs.nixlore.dev> <311171.rc1608866522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311171#discussion_r1609106511
X-GitHub-Login: tsheinen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/cvc5/default.nix b/pkgs/applications/science/logic/cvc5/default.nix
> @@ -1,4 +1,6 @@
> -{ lib, stdenv, fetchFromGitHub, pkg-config, cmake, flex, cadical, symfpu, gmp, python3, gtest, libantlr3c, antlr3_4, boost, jdk }:
> +{ lib, stdenv, fetchFromGitHub, pkg-config, cmake, flex, cadical, symfpu, gmp, python3, gtest, libantlr3c, antlr3_4, boost, jdk, pythonBindings ? false }:
> +
> +with lib;

Oh, I see -- that makes sense in retrospect.  I'll adjust it to not use `with`. 

Could you elaborate on the issue with the diffs? I can reformat it while I'm at it but I don't understand which diffs we're talking about.
