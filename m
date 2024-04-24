From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdupes: 2.2.1 -> 2.3.0
Date: Wed, 24 Apr 2024 10:49:09 +0000
Message-ID: <305963.rc1577686078@nixpkgs.nixlore.dev>
In-Reply-To: <305963.rc1576773258@nixpkgs.nixlore.dev>
References: <305963@nixpkgs.nixlore.dev> <305963.rc1576773258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305963#discussion_r1577686078
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fdupes/default.nix b/pkgs/tools/misc/fdupes/default.nix
> @@ -1,18 +1,32 @@
> [...]
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, autoreconfHook
> +, pkg-config
> +, ncurses
> +, pcre2
> +, sqlite}:

Thanks for catching that!
