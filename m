From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] temurin-{,jre-}bin-23: drop, open{jdk,jfx}23: drop
Date: Wed, 14 May 2025 07:40:54 +0000
Message-ID: <403247.rc2088283953@nixpkgs.nixlore.dev>
In-Reply-To: <403247.patch.cfafc746eaf5@nixpkgs.nixlore.dev>
References: <403247@nixpkgs.nixlore.dev> <403247.patch.cfafc746eaf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403247#discussion_r2088283953
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1791,6 +1791,8 @@ mapAliases {
>    temurin-bin-16 = throw "Temurin 16 has been removed as it has reached its end of life"; # Added 2024-08-01
>    temurin-jre-bin-22 = throw "Temurin 22 has been removed as it has reached its end of life"; # Added 2024-09-24
>    temurin-bin-22 = throw "Temurin 22 has been removed as it has reached its end of life"; # Added 2024-09-24
> +  temurin-jre-bin-23 = throw "Temurin 23 has been removed as it has reached its end of life"; # Added 2025-05-01
> +  temurin-bin-23 = throw "Temurin 23 has been removed as it has reached its end of life"; # Added 2025-05-01

Probably we want these for jdk23 too
