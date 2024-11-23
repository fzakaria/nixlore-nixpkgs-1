From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nextcloud: add recognize app
Date: Sat, 23 Nov 2024 19:58:37 +0000
Message-ID: <333545.rc1855259437@nixpkgs.nixlore.dev>
In-Reply-To: <333545.rc1855171931@nixpkgs.nixlore.dev>
References: <333545@nixpkgs.nixlore.dev> <333545.rc1855171931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333545#discussion_r1855259437
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1,11 +1,17 @@
> -/* The top-level package collection of nixpkgs.
> - * It is sorted by categories corresponding to the folder names in the /pkgs
> - * folder. Inside the categories packages are roughly sorted by alphabet, but
> - * strict sorting has been long lost due to merges. Please use the full-text
> - * search of your editor. ;)
> - * Hint: ### starts category names.
> - */
> -{ lib, noSysDirs, config, overlays }:

Rebased on latest nixos-unstable and fixed that commit
