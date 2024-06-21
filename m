From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprlandPlugins: init upstream hyprland-plugins at 0.41.1, hy3: 0.41.0 -> 0.41.1
Date: Fri, 21 Jun 2024 18:45:34 +0000
Message-ID: <321575.rc1649319462@nixpkgs.nixlore.dev>
In-Reply-To: <321575.rc1649297148@nixpkgs.nixlore.dev>
References: <321575@nixpkgs.nixlore.dev> <321575.rc1649297148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321575#discussion_r1649319462
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix
> @@ -1,27 +1,77 @@
> [...]
> +        hyprwinwrap = "xwinwrap-like";
>        };
> -    });
>  
> -  plugins = {
> -    hy3 = { fetchFromGitHub, cmake, hyprland }:
> +  plugins = hyprland-plugins // {
> +    hy3 =

Sure. I'll leave `default.nix` as the entrypoint.
