From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {wlroots_0_17, tinywl, dwl, waybox, wio}: update
Date: Thu, 23 Nov 2023 12:55:20 +0000
Message-ID: <269359.rc1403353988@nixpkgs.nixlore.dev>
In-Reply-To: <269359.patch.74cff0aa8d4b@nixpkgs.nixlore.dev>
References: <269359@nixpkgs.nixlore.dev> <269359.patch.74cff0aa8d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269359#discussion_r1403353988
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland/wlroots.nix b/pkgs/applications/window-managers/hyprwm/hyprland/wlroots.nix
> @@ -2,38 +2,9 @@
> [...]
> -    NIX_CFLAGS_COMPILE = toString [
> -      "-Wno-error=sign-conversion"
> -    ];
> -  });
> -in
>  wlroots.overrideAttrs
>    (old: {
>      version = "0.17.0-dev";

Isn't this fully released by now?
