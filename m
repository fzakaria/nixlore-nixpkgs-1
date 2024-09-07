From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libjaylink: Move package definition into by-name directory
Date: Sat, 07 Sep 2024 00:40:47 +0000
Message-ID: <338675.rc1747840594@nixpkgs.nixlore.dev>
In-Reply-To: <338675.rc1747714482@nixpkgs.nixlore.dev>
References: <338675@nixpkgs.nixlore.dev> <338675.rc1747714482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338675#discussion_r1747840594
X-GitHub-Login: felixsinger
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

Done.
