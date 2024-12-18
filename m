From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (pkgs, nixos)/unl0kr - update to accomodate upstream changes
Date: Wed, 18 Dec 2024 15:50:01 +0000
Message-ID: <362825.rc1890463956@nixpkgs.nixlore.dev>
In-Reply-To: <362825.patch.66e4c2103dc8@nixpkgs.nixlore.dev>
References: <362825@nixpkgs.nixlore.dev> <362825.patch.66e4c2103dc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362825#discussion_r1890463956
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1325,6 +1325,7 @@ mapAliases {
>    unifi8 = unifi; # Added 2024-11-15
>    unifiLTS = throw "'unifiLTS' has been removed since UniFi no longer has LTS and stable releases. Use `pkgs.unifi` instead."; # Added 2024-04-11
>    unifiStable = throw "'unifiStable' has been removed since UniFi no longer has LTS and stable releases. Use `pkgs.unifi` instead."; # Converted to throw 2024-04-11
> +  unl0kr = throw "'unl0kr' is now included with buffybox. Use `pkgs.buffybox` instead.";

Should we add a comment with the date at the end?
