From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce4-embed-plugin: remove
Date: Wed, 11 Sep 2024 15:46:27 +0000
Message-ID: <327303.rc1755020700@nixpkgs.nixlore.dev>
In-Reply-To: <327303.rc1677913322@nixpkgs.nixlore.dev>
References: <327303@nixpkgs.nixlore.dev> <327303.rc1677913322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327303#discussion_r1755020700
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1476,6 +1476,7 @@ mapAliases ({
>    xcbuild6Hook = throw "'xcbuild6Hook has been renamed to/replaced by 'xcbuildHook'"; # Added 2023-12-10
>    xcodebuild6 = throw "'xcodebuild6' has been renamed to/replaced by 'xcodebuild'"; # Added 2023-12-10
>    xdg_utils = xdg-utils; # Added 2021-02-01
> +  xfce4-embed-plugin = throw "xfce4-embed-plugin has been removed, as it was broken"; # Added 2024-07-15

There is an alias section already where this can be put
