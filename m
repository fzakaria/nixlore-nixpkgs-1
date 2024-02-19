From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eww: unstable-2023-08-18 -> 0.5.0
Date: Mon, 19 Feb 2024 10:55:22 +0000
Message-ID: <289595.rc1494370887@nixpkgs.nixlore.dev>
In-Reply-To: <289595.rc1493617650@nixpkgs.nixlore.dev>
References: <289595@nixpkgs.nixlore.dev> <289595.rc1493617650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289595#discussion_r1494370887
X-GitHub-Login: a-kenji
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

Yes, it needs to be updated:

> error: build of '/nix/store/qqr5gpd4fjr1pvm3m7zqgqjbck1bz6gl-eww-0.5.0-vendor.tar.gz.drv' on - failed: hash mismatch in fixed-output derivation '/nix/store/qqr5gpd4fjr1pvm3m7zqgqjbck1bz6gl-eww-0.5.0-vendor.tar.gz.drv':
         specified: sha256-4yeu5AgleZMOLKNynGMd0XuyZxyyZ+RmzNtuJiNPN8g=
            got:    sha256-IirFE714NZmppLjwbWk6fxcmRXCUFzB4oxOxBvmYu5U=

```suggestion
  cargoHash = "sha256-IirFE714NZmppLjwbWk6fxcmRXCUFzB4oxOxBvmYu5U=";
```
