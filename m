From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {wayfire, wayfire-plugins-extra}: 0.8.0 -> 0.8.1; wayfirePlugins.{focus-request,wayfire-shadows,wwp-switcher}: init
Date: Wed, 27 Mar 2024 14:37:15 +0000
Message-ID: <296824.rc1541245909@nixpkgs.nixlore.dev>
In-Reply-To: <296824.rc1537783306@nixpkgs.nixlore.dev>
References: <296824@nixpkgs.nixlore.dev> <296824.rc1537783306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296824#discussion_r1541245909
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix b/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix
> @@ -52,12 +38,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      xcbutilwm
>      gtkmm3
>      gtk-layer-shell
>    ];
>  
> -  mesonFlags = [ "--sysconfdir /etc" ];
> +  mesonFlags = [
> +    # plugins in submodule, packaged individually

I have no idea what e.g. gtk-layer-shell is for then, but since this is not related to this bump I won't block on this :see_no_evil:
