From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce4-embed-plugin: remove
Date: Mon, 15 Jul 2024 14:21:32 +0000
Message-ID: <327303.rc1677913322@nixpkgs.nixlore.dev>
In-Reply-To: <327303@nixpkgs.nixlore.dev>
References: <327303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327303#discussion_r1677913322
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1476,6 +1476,7 @@ mapAliases ({
>    xcbuild6Hook = throw "'xcbuild6Hook has been renamed to/replaced by 'xcbuildHook'"; # Added 2023-12-10
>    xcodebuild6 = throw "'xcodebuild6' has been renamed to/replaced by 'xcodebuild'"; # Added 2023-12-10
>    xdg_utils = xdg-utils; # Added 2021-02-01
> +  xfce4-embed-plugin = throw "xfce4-embed-plugin has been removed, as it was broken"; # Added 2024-07-15

I guess we want to add the throw in `pkgs/desktops/xfce/default.nix` (since the package is under the `xfce` scope)?
