From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edopro: 40.1.4 -> 41.0.2
Date: Tue, 29 Apr 2025 01:58:11 +0000
Message-ID: <400930.rc2065216880@nixpkgs.nixlore.dev>
In-Reply-To: <400930.patch.160d74ddfba4@nixpkgs.nixlore.dev>
References: <400930@nixpkgs.nixlore.dev> <400930.patch.160d74ddfba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400930#discussion_r2065216880
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -244,21 +317,62 @@ let
> [...]
> +            rm "$EDOPRO_DIR"/config/io.github.edo9300.EDOPro.desktop.in
> +        fi
> +
> +        # Different versions provide different assets. Some are necessary for the game to run properly (configs for
> +        # where to get incremental updates from, online servers, card scripting, certificates for communication etc),
> +        # and some are optional nice-haves (example decks). It's also possible to override assets with custom skins.
> +        #
> +        # Don't try to manage all of this across versions, just inform the user that they may need to migrate their

Why don't we handle it, why did we give up so soon?
