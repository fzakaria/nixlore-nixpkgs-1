From: "sysedwinistrator" <sysedwinistrator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minetest: 5.8.0 -> 5.9.0
Date: Mon, 12 Aug 2024 19:59:25 +0000
Message-ID: <334206.rc1714302516@nixpkgs.nixlore.dev>
In-Reply-To: <334206.rc1714279889@nixpkgs.nixlore.dev>
References: <334206@nixpkgs.nixlore.dev> <334206.rc1714279889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334206#discussion_r1714302516
X-GitHub-Login: sysedwinistrator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36046,10 +36046,9 @@ with pkgs;
>    moon-buggy = callPackage ../games/moon-buggy { };
>  
>    minetest = callPackage ../games/minetest {

I generally try avoid refactoring more than I need to when I make changes to code other people are working on. IMHO it also makes the review unnecessarily hard. In this case because moving the file to a new path can easily break the diff.

@AndersonTorres if you think this is a good idea,  we could do it in another PR after this one. After all, it should not cause any rebuilds if done correctly.
