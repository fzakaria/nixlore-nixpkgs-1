From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlandPlugins.hyprsplit: init at 0.43.0
Date: Sat, 28 Sep 2024 10:27:27 +0000
Message-ID: <342075.rc1779460217@nixpkgs.nixlore.dev>
In-Reply-To: <342075.patch.5d0617ac822c@nixpkgs.nixlore.dev>
References: <342075@nixpkgs.nixlore.dev> <342075.patch.5d0617ac822c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342075#discussion_r1779460217
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix
> @@ -26,6 +26,7 @@ let
>  
>    plugins = lib.mergeAttrsList [
>      { hy3 = import ./hy3.nix; }
> +    { hyprsplit = import ./hyprsplit.nix; }

Should be ordered alphabetically, so after hyprspace.
