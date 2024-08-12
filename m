From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minetest: 5.8.0 -> 5.9.0
Date: Mon, 12 Aug 2024 23:32:12 +0000
Message-ID: <334206.rc1714472523@nixpkgs.nixlore.dev>
In-Reply-To: <334206.rc1714279889@nixpkgs.nixlore.dev>
References: <334206@nixpkgs.nixlore.dev> <334206.rc1714279889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334206#discussion_r1714472523
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36046,10 +36046,9 @@ with pkgs;
>    moon-buggy = callPackage ../games/moon-buggy { };
>  
>    minetest = callPackage ../games/minetest {

> Why?

1. Less lines in all-packages.nix
2. One of the preconditions of the merge bot is packages in by-name
3. https://github.com/NixOS/nixpkgs/pull/334206#discussion_r1714470640

> That’s by no means mandatory. 

Not prohibited either (slightly encouraged in refactors).

> No reason to block what is otherwise an improvement on that.

Albeit I do not have true blocking power, I apologize -  it was not my intention to block this.
