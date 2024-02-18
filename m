From: "adomixaszvers" <adomixaszvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eww: unstable-2023-08-18 -> 0.5.0
Date: Sun, 18 Feb 2024 06:32:01 +0000
Message-ID: <289595.rc1493617650@nixpkgs.nixlore.dev>
In-Reply-To: <289595.patch.07cc28b7bccf@nixpkgs.nixlore.dev>
References: <289595@nixpkgs.nixlore.dev> <289595.patch.07cc28b7bccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289595#discussion_r1493617650
X-GitHub-Login: adomixaszvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/eww/default.nix b/pkgs/applications/window-managers/eww/default.nix
> @@ -5,32 +5,26 @@
> [...]
>      repo = "eww";
> -    rev = "a9a35c1804d72ef92e04ee71555bd9e5a08fa17e";
> -    hash = "sha256-GEysmNDm+olt1WXHzRwb4ZLifkXmeP5+APAN3b81/Og=";
> +    rev = "387d344690903949121040f8a892f946e323c472";
> +    hash = "sha256-06d8pm1cyg0zpa1kcnzzja2ia3c4glyr6ngkw1hs6l1pivj64kza";
>    };
>  
>    cargoHash = "sha256-4yeu5AgleZMOLKNynGMd0XuyZxyyZ+RmzNtuJiNPN8g=";

You might update `cargoHash` if any of cargo dependencies were updated.
