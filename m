From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [wip] create categories.nix
Date: Fri, 12 Jul 2024 21:09:35 +0000
Message-ID: <325357.rc1676462086@nixpkgs.nixlore.dev>
In-Reply-To: <325357.rc1668358908@nixpkgs.nixlore.dev>
References: <325357@nixpkgs.nixlore.dev> <325357.rc1668358908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325357#discussion_r1676462086
X-GitHub-Login: 7c6f434c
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

In the sense of a function mapping preimages to images. Automatically deciding something based on FreeDesktop.org categories might be useful even we decide the same thing for specific different categories.
