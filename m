From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprshade: fix systemd user service
Date: Sat, 13 Apr 2024 10:30:50 +0000
Message-ID: <299984.rc1563939903@nixpkgs.nixlore.dev>
In-Reply-To: <299984.patch.21ac8f8cd880@nixpkgs.nixlore.dev>
References: <299984@nixpkgs.nixlore.dev> <299984.patch.21ac8f8cd880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299984#discussion_r1563939903
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprshade/default.nix b/pkgs/applications/window-managers/hyprwm/hyprshade/default.nix
> @@ -20,12 +22,15 @@ buildPythonPackage rec {
> [...]
>      hatchling
> +    makeWrapper
>    ];
>  
>    propagatedBuildInputs = [ more-itertools click ];
>  
>    postFixup = ''
>      wrapProgram $out/bin/hyprshade --set HYPRSHADE_SHADERS_DIR $out/share/hyprshade/shaders

Those must be combined into one
