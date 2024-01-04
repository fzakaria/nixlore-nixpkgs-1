From: "shard77" <shard77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalpel: init at 2.1
Date: Thu, 04 Jan 2024 21:29:41 +0000
Message-ID: <278750.rc1442269514@nixpkgs.nixlore.dev>
In-Reply-To: <278750.rc1442213160@nixpkgs.nixlore.dev>
References: <278750@nixpkgs.nixlore.dev> <278750.rc1442213160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278750#discussion_r1442269514
X-GitHub-Login: shard77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scalpel/package.nix b/pkgs/by-name/sc/scalpel/package.nix
> @@ -0,0 +1,54 @@
> +{ lib
> +, fetchFromGitHub
> +, stdenv
> +, autoconf
> +, automake

Tried using `autoreconfHook` , I get some runtime errors on build, and would need to create a patch for `Makefile.am`. Would it be better to rollback and use `autoconf` and `automake` or to create the patch file and use `autoreconfHook` ?
