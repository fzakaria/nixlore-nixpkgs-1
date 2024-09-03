From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: use fhsenv to fix minecraft >1.19 and unmark as broken
Date: Tue, 03 Sep 2024 12:24:12 +0000
Message-ID: <326374.rc1741968360@nixpkgs.nixlore.dev>
In-Reply-To: <326374.patch.67d3481067ea@nixpkgs.nixlore.dev>
References: <326374@nixpkgs.nixlore.dev> <326374.patch.67d3481067ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326374#discussion_r1741968360
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minecraft/default.nix b/pkgs/games/minecraft/default.nix
> @@ -1,12 +1,11 @@
> [...]
> +, fetchzip
>  , nixosTests
>  , copyDesktopItems
>  , makeDesktopItem
> -, makeWrapper
> -, wrapGAppsHook3
> -, gobject-introspection
> -, jre # old or modded versions of the game may require Java 8 (https://aur.archlinux.org/packages/minecraft-launcher/#pinned-674960)

I have a question, does it work with old minecraft versions as per the above warning?
