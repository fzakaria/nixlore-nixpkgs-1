From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {wlroots_0_17, tinywl, dwl, waybox, wio}: update
Date: Thu, 23 Nov 2023 17:25:38 +0000
Message-ID: <269359.rc1403625029@nixpkgs.nixlore.dev>
In-Reply-To: <269359.rc1403353988@nixpkgs.nixlore.dev>
References: <269359@nixpkgs.nixlore.dev> <269359.rc1403353988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269359#discussion_r1403625029
X-GitHub-Login: fufexan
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

@wineee not planned, we'll likely change the version to `0.18.0-dev` on the next Hyprland release.
