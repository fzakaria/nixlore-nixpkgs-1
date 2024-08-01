From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce4-embed-plugin: remove
Date: Thu, 01 Aug 2024 12:57:31 +0000
Message-ID: <327303.rc1700095944@nixpkgs.nixlore.dev>
In-Reply-To: <327303.rc1677913322@nixpkgs.nixlore.dev>
References: <327303@nixpkgs.nixlore.dev> <327303.rc1677913322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327303#discussion_r1700095944
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1476,6 +1476,7 @@ mapAliases ({
>    xcbuild6Hook = throw "'xcbuild6Hook has been renamed to/replaced by 'xcbuildHook'"; # Added 2023-12-10
>    xcodebuild6 = throw "'xcodebuild6' has been renamed to/replaced by 'xcodebuild'"; # Added 2023-12-10
>    xdg_utils = xdg-utils; # Added 2021-02-01
> +  xfce4-embed-plugin = throw "xfce4-embed-plugin has been removed, as it was broken"; # Added 2024-07-15

Do we want throws there? I thought removed those to not overwhelm hydra with error message reports (performance).
