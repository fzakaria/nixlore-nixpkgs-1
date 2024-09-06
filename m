From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libjaylink: Move package definition into by-name directory
Date: Fri, 06 Sep 2024 21:03:55 +0000
Message-ID: <338675.rc1747714482@nixpkgs.nixlore.dev>
In-Reply-To: <338675.patch.844c32097b6c@nixpkgs.nixlore.dev>
References: <338675@nixpkgs.nixlore.dev> <338675.patch.844c32097b6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338675#discussion_r1747714482
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libjaylink/package.nix b/pkgs/by-name/li/libjaylink/package.nix
> @@ -1,5 +1,8 @@
> -{ fetchFromGitLab, lib, stdenv
> -, autoreconfHook, pkg-config
> +{ fetchFromGitLab
> +, lib
> +, stdenv
> +, autoreconfHook
> +, pkg-config

In any case if you're going to reformat, this is the old `nixfmt`, please use `nixfmt` from the `nixfmt-rfc-style` package (or just run `nix-shell` in the root of the nixpkgs clone and use that `nixfmt`)
