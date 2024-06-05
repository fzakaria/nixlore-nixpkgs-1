From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc: add a generic section on exploring package sets
Date: Wed, 05 Jun 2024 10:10:44 +0000
Message-ID: <317392.rc1627429416@nixpkgs.nixlore.dev>
In-Reply-To: <317392.patch.4ac30f847b33@nixpkgs.nixlore.dev>
References: <317392@nixpkgs.nixlore.dev> <317392.patch.4ac30f847b33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317392#discussion_r1627429416
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
> @@ -25,21 +25,12 @@ All of these packages are originally defined in the `haskellPackages` package
> [...]
> 
> -```console
> -$ nix-env -f '<nixpkgs>' -qaP -A haskellPackages
> -haskellPackages.a50                                                         a50-0.5
> -haskellPackages.AAI                                                         AAI-0.2.0.1
> -haskellPackages.aasam                                                       aasam-0.2.0.0
> -haskellPackages.abacate                                                     abacate-0.0.0.0
> -haskellPackages.abc-puzzle                                                  abc-puzzle-0.2.1

The new method does not show version information which might be critical.

It'd be great to retain the example output in any case though.
