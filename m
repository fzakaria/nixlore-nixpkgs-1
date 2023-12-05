From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlandPlugins.hy3: init at 0.32.0
Date: Tue, 05 Dec 2023 20:20:11 +0000
Message-ID: <265288.rc1416234887@nixpkgs.nixlore.dev>
In-Reply-To: <265288.patch.8222fa33b338@nixpkgs.nixlore.dev>
References: <265288@nixpkgs.nixlore.dev> <265288.patch.8222fa33b338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265288#discussion_r1416234887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5694,6 +5694,8 @@ with pkgs;
>  
>    hyprshade = python311Packages.callPackage ../applications/window-managers/hyprwm/hyprshade { };
>  
> +  hyprlandPlugins = recurseIntoAttrs (callPackage ../application/window-managers/hyprwm/hyprland/plugins.nix { });

```suggestion
  hyprlandPlugins = recurseIntoAttrs (callPackage ../applications/window-managers/hyprwm/hyprland/plugins.nix { });
```

see https://gist.github.com/GrahamcOfBorg/f430b5f70beffcd850e48764cd2efbad#file-output-path-comparison-L141
