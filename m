From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] digikam: modernize, update, and use Qt 6; libsForQt5.libqtav: drop
Date: Tue, 23 Jul 2024 19:13:35 +0000
Message-ID: <329470.rc1688583434@nixpkgs.nixlore.dev>
In-Reply-To: <329470.rc1688553765@nixpkgs.nixlore.dev>
References: <329470@nixpkgs.nixlore.dev> <329470.rc1688553765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329470#discussion_r1688583434
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -726,6 +726,7 @@ mapAliases ({
>    liblastfm = libsForQt5.liblastfm; # Added 2020-06-14
>    libmongo-client = throw "'libmongo-client' has been removed, upstream gone"; # Added 2023-06-22
>    libpulseaudio-vanilla = libpulseaudio; # Added 2022-04-20
> +  libqtav = throw "libqtav has been removed as it was abandoned upstream"; # Added 2024-07-14

I don't know of any such deprecation process, nor was I able to find any in the git history. It seems people just drop it.

Examples:
* 4e8ad00ae81e70f4e4db7dfc7e67d9c853f0d6b6
* 0bd5909ea7ae25fb5cd2667128d3c161abcbdb76
* ea88f8313ea31b0e76cac6a396dab416dc93b014
