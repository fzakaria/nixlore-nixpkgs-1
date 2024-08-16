From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quickfix: fix build on darwin
Date: Fri, 16 Aug 2024 04:28:19 +0000
Message-ID: <333268.rc1719282139@nixpkgs.nixlore.dev>
In-Reply-To: <333268.rc1710284522@nixpkgs.nixlore.dev>
References: <333268@nixpkgs.nixlore.dev> <333268.rc1710284522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333268#discussion_r1719282139
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quickfix/default.nix b/pkgs/development/libraries/quickfix/default.nix
> @@ -18,6 +18,7 @@ stdenv.mkDerivation rec {
>        sha256 = "1wlk4j0wmck0zm6a70g3nrnq8fz0id7wnyxn81f7w048061ldhyd";
>      })
>      ./disableUnitTests.patch
> +    ./glibtoolize.patch

In that case I would use `--replace-fail`.
