From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {wayfire, wayfire-plugins-extra}: 0.8.0 -> 0.8.1; wayfirePlugins.{focus-request,wayfire-shadows,wwp-switcher}: init
Date: Sat, 23 Mar 2024 16:40:32 +0000
Message-ID: <296824.rc1536659569@nixpkgs.nixlore.dev>
In-Reply-To: <296824.rc1535694844@nixpkgs.nixlore.dev>
References: <296824@nixpkgs.nixlore.dev> <296824.rc1535694844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296824#discussion_r1536659569
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/default.nix b/pkgs/applications/window-managers/wayfire/default.nix
> @@ -8,6 +8,7 @@
>  , wf-config
>  , cairo
>  , doctest
> +, doxygen

It may be because the wlroots 0.16 version was used before, which caused the wlroots(0.17) in submodule to start compiling, which is actually not needed.
