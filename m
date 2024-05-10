From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dillo: 3.0.5-unstable-2021-02-09 -> 3.1.0
Date: Fri, 10 May 2024 07:43:09 +0000
Message-ID: <309188.rc1596391017@nixpkgs.nixlore.dev>
In-Reply-To: <309188.patch.4e2093f58268@nixpkgs.nixlore.dev>
References: <309188@nixpkgs.nixlore.dev> <309188.patch.4e2093f58268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309188#discussion_r1596391017
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dillong/package.nix b/pkgs/by-name/di/dillong/package.nix
> @@ -1,16 +1,17 @@
> [...]
> +  lib,
> +  autoreconfHook,
> +  fetchFromGitHub,
> +  fltk,
> +  mbedtls_2,
> +  pkg-config,
> +  stdenv,
> +  which,

Nitpick: gratuitous reformatting

edit: oh, I see you sorted the list
