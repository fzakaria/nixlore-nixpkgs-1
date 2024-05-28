From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] freebsd: various improvements and new packages
Date: Tue, 28 May 2024 07:09:09 +0000
Message-ID: <315176.rc1616707908@nixpkgs.nixlore.dev>
In-Reply-To: <315176.rc1616638976@nixpkgs.nixlore.dev>
References: <315176@nixpkgs.nixlore.dev> <315176.rc1616638976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315176#discussion_r1616707908
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libncurses.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libncurses.nix
> @@ -0,0 +1,25 @@
> [...]
> +  lib,
> +  versionInfo,
> +  mkDerivation,
> +  libncurses-tinfo,
> +  ...
> +}:
> +mkDerivation {
> +  path = "lib/ncurses/ncurses";

`/nix/store/wf6yhi6c33dv5n18vj68pj8cim7k4bqa-binutils/bin/ld: cannot find -ltermcapw: No such file or directory`

freebsd's ncurses provides different libraries from normal ncurses.
