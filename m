From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [wip] create categories.nix
Date: Mon, 08 Jul 2024 11:46:46 +0000
Message-ID: <325357.rc1668479617@nixpkgs.nixlore.dev>
In-Reply-To: <325357.rc1668269635@nixpkgs.nixlore.dev>
References: <325357@nixpkgs.nixlore.dev> <325357.rc1668269635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325357#discussion_r1668479617
X-GitHub-Login: eclairevoyant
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

was this generated via script, then?
