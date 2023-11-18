From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moon-buggy: add darwin compatibility
Date: Sat, 18 Nov 2023 04:38:17 +0000
Message-ID: <268219.rc1398072422@nixpkgs.nixlore.dev>
In-Reply-To: <268219.patch.de06161146c0@nixpkgs.nixlore.dev>
References: <268219@nixpkgs.nixlore.dev> <268219.patch.de06161146c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268219#discussion_r1398072422
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/moon-buggy/default.nix b/pkgs/games/moon-buggy/default.nix
> @@ -1,5 +1,9 @@
> -{lib, stdenv, fetchurl, ncurses}:
> -
> +{ lib
> +, stdenv
> +, fetchurl
> +, ncurses
> +,

```suggestion
```
