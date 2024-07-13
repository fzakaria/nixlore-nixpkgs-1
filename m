From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [wip] create categories.nix
Date: Sat, 13 Jul 2024 00:31:23 +0000
Message-ID: <325357.rc1676579899@nixpkgs.nixlore.dev>
In-Reply-To: <325357.rc1668358908@nixpkgs.nixlore.dev>
References: <325357@nixpkgs.nixlore.dev> <325357.rc1668358908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325357#discussion_r1676579899
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/categories.nix b/lib/categories.nix
> @@ -0,0 +1,949 @@
> [...]
> +     * keep the lists alphabetically sorted;
> +     * test the validity of the format with:
> +         nix-build lib/tests/categories.nix
> +*/
> +{ lib }:
> +
> +let
> +  mainCategories = {

Image in the sense of mathematical functions? "We do not need a bijective mapping between Appstream and Nix Categories"?
