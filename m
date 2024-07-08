From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tribler: fix runtime failure; libtorrent-rasterbar-2_0_x, libtorrent-rasterbar-1_2_x: migrate to pkgs/by-name
Date: Mon, 08 Jul 2024 00:13:21 +0000
Message-ID: <325297.rc1667802154@nixpkgs.nixlore.dev>
In-Reply-To: <325297.rc1667791321@nixpkgs.nixlore.dev>
References: <325297@nixpkgs.nixlore.dev> <325297.rc1667791321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325297#discussion_r1667802154
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6883,7 +6883,7 @@ self: super: with self; {
>  
>    libtmux = callPackage ../development/python-modules/libtmux { };
>  
> -  libtorrent-rasterbar = (toPythonModule (pkgs.libtorrent-rasterbar.override { inherit python; })).python;

~~On that note, should I also explicitly mark ` libtorrent-rasterbar-1_2_x` as disabled for 3.12 and up? (Couldn't figure out how to fix it, and the 2_0_x patch didn't do it.)~~

edit: confused myself, 1.2.x isn't used as a python module anywhere
