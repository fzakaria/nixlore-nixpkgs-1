From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {citra,yuzuPackages}: remove package
Date: Mon, 04 Mar 2024 21:18:56 +0000
Message-ID: <293312.rc1511811552@nixpkgs.nixlore.dev>
In-Reply-To: <293312.patch.9b90f685e58c@nixpkgs.nixlore.dev>
References: <293312@nixpkgs.nixlore.dev> <293312.patch.9b90f685e58c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293312#discussion_r1511811552
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1220,10 +1222,11 @@ mapAliases ({
>    yafaray-core = libyafaray; # Added 2022-09-23
>    yarn2nix-moretea-openssl_1_1 = throw "'yarn2nix-moretea-openssl_1_1' has been removed."; # Added 2023-02-04
>    yubikey-manager4 = throw "yubikey-manager4 has been removed, since it is no longer required by yubikey-manager-qt. Please update to yubikey-manager."; # Added 2024-01-14
> -  yuzu-ea = yuzuPackages.early-access; # Added 2022-08-18
> -  yuzu-early-access = yuzuPackages.early-access; # Added 2023-12-29
> -  yuzu = yuzuPackages.mainline; # Added 2021-01-25
> -  yuzu-mainline = yuzuPackages.mainline; # Added 2023-12-29
> +  yuzu-ea = throw "yuzu-ea has been removed from nixpkgs, as it has been deleted upstream"; # Added 2024-03-04

I would wrote "taken down" instead of "deleted". 
But it is just me angry and sad.
