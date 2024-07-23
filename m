From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] digikam: modernize, update, and use Qt 6; libsForQt5.libqtav: drop
Date: Tue, 23 Jul 2024 19:06:33 +0000
Message-ID: <329470.rc1688567501@nixpkgs.nixlore.dev>
In-Reply-To: <329470.rc1688553765@nixpkgs.nixlore.dev>
References: <329470@nixpkgs.nixlore.dev> <329470.rc1688553765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329470#discussion_r1688567501
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -726,6 +726,7 @@ mapAliases ({
>    liblastfm = libsForQt5.liblastfm; # Added 2020-06-14
>    libmongo-client = throw "'libmongo-client' has been removed, upstream gone"; # Added 2023-06-22
>    libpulseaudio-vanilla = libpulseaudio; # Added 2022-04-20
> +  libqtav = throw "libqtav has been removed as it was abandoned upstream"; # Added 2024-07-14

Right. Do we have any solution for making aliases in `libsForQt5`?
