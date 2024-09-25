From: "natsukagami" <natsukagami@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-next: Init at 3.5.1
Date: Wed, 25 Sep 2024 09:04:42 +0000
Message-ID: <336735.rc1774853476@nixpkgs.nixlore.dev>
In-Reply-To: <336735.patch.a03eab619f78@nixpkgs.nixlore.dev>
References: <336735@nixpkgs.nixlore.dev> <336735.patch.a03eab619f78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336735#discussion_r1774853476
X-GitHub-Login: natsukagami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scala/bare.nix b/pkgs/development/compilers/scala/bare.nix
> @@ -20,23 +30,27 @@ stdenv.mkDerivation rec {
> [...]
> -       Dotty is a platform to try out new language concepts and compiler technologies for Scala.
> -       The focus is mainly on simplification. We remove extraneous syntax (e.g. no XML literals),
> -       and try to boil down Scala’s types into a smaller set of more fundamental constructs.
> -       The theory behind these constructs is researched in DOT, a calculus for dependent object types.
> +      Dotty is a platform to try out new language concepts and compiler technologies for Scala.
> +      The focus is mainly on simplification. We remove extraneous syntax (e.g. no XML literals),
> +      and try to boil down Scala’s types into a smaller set of more fundamental constructs.
> +      The theory behind these constructs is researched in DOT, a calculus for dependent object types.

I think we should no longer advertise Dotty as an experimental platform, as it is now *the* Scala 3 compiler. Simplifying it to just

> The Scala 3 compiler, also known as Dotty.

Should work imo.
