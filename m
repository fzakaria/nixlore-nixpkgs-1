From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleprompter: remove
Date: Sat, 23 Mar 2024 00:23:03 +0000
Message-ID: <295852.rc1536451826@nixpkgs.nixlore.dev>
In-Reply-To: <295852.patch.cdbca7d1d4b6@nixpkgs.nixlore.dev>
References: <295852@nixpkgs.nixlore.dev> <295852.patch.cdbca7d1d4b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295852#discussion_r1536451826
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1132,6 +1132,7 @@ mapAliases ({
>    tdesktop = telegram-desktop; # Added 2023-04-07
>    telegram-cli = throw "telegram-cli was removed because it was broken and abandoned upstream"; # Added 2023-07-28
>    teleport_11 = throw "teleport 11 has been removed as it is EOL. Please upgrade to Teleport 12 or later"; # Added 2023-11-27
> +  teleprompter = throw "teleprompter has been removed. reason: upstream dead and does not work with recent electron versions"; # Adedd 2024-03-14

`Adedd` is misspelled
