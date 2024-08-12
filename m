From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minetest: 5.8.0 -> 5.9.0
Date: Mon, 12 Aug 2024 19:36:40 +0000
Message-ID: <334206.rc1714279889@nixpkgs.nixlore.dev>
In-Reply-To: <334206.patch.873934134d0a@nixpkgs.nixlore.dev>
References: <334206@nixpkgs.nixlore.dev> <334206.patch.873934134d0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334206#discussion_r1714279889
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36046,10 +36046,9 @@ with pkgs;
>    moon-buggy = callPackage ../games/moon-buggy { };
>  
>    minetest = callPackage ../games/minetest {

Push an extra commit migrating this to by-name.
