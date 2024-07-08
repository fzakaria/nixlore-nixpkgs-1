From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [wip] create categories.nix
Date: Mon, 08 Jul 2024 09:05:12 +0000
Message-ID: <325357.rc1668269635@nixpkgs.nixlore.dev>
In-Reply-To: <325357.patch.9cfb472251bd@nixpkgs.nixlore.dev>
References: <325357@nixpkgs.nixlore.dev> <325357.patch.9cfb472251bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325357#discussion_r1668269635
X-GitHub-Login: SuperSandro2000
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

Don't you think this list is way, way to long to start with?
