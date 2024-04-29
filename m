From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: migrate some packages to finalAttrs, also reference lib explicitly in meta
Date: Mon, 29 Apr 2024 13:38:28 +0000
Message-ID: <307188.rc1583111730@nixpkgs.nixlore.dev>
In-Reply-To: <307188.rc1583068274@nixpkgs.nixlore.dev>
References: <307188@nixpkgs.nixlore.dev> <307188.rc1583068274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307188#discussion_r1583111730
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keydb/package.nix b/pkgs/by-name/ke/keydb/package.nix
> @@ -1,31 +1,30 @@
> [...]
> -  jemalloc,
> -  which,
> -  tcl,
> -  tcltls,
> -  ps,
> -  getconf,
> -  nixosTests,
> +{ stdenv

Updated, thanks!
