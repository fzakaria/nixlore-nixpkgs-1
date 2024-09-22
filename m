From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal-hyprland: 1.3.3 -> 1.3.5; hyprutils: 0.2.1 -> 0.2.2
Date: Sun, 22 Sep 2024 17:27:29 +0000
Message-ID: <343764.rc1770599022@nixpkgs.nixlore.dev>
In-Reply-To: <343764.patch.ed4f15376aa9@nixpkgs.nixlore.dev>
References: <343764@nixpkgs.nixlore.dev> <343764.patch.ed4f15376aa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343764#discussion_r1770599022
X-GitHub-Login: fufexan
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

Why add slurp if it's not used anywhere?
