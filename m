From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal-hyprland: 1.3.3 -> 1.3.5; hyprutils: 0.2.1 -> 0.2.2
Date: Sun, 22 Sep 2024 18:02:14 +0000
Message-ID: <343764.rc1770604703@nixpkgs.nixlore.dev>
In-Reply-To: <343764.rc1770599022@nixpkgs.nixlore.dev>
References: <343764@nixpkgs.nixlore.dev> <343764.rc1770599022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343764#discussion_r1770604703
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/xdg-desktop-portal-hyprland/default.nix b/pkgs/applications/window-managers/hyprwm/xdg-desktop-portal-hyprland/default.nix
> @@ -2,74 +2,56 @@
> [...]
>    libdrm,
>    mesa,
>    pipewire,
>    qtbase,
>    qttools,
>    qtwayland,
>    sdbus-cpp,
> +  slurp,

it was there before, but haven't tested it whether it is actually needed. It's `binPath` is added to `hyprland-share-picker` wrapper.
