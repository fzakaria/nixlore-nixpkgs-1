From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlandPlugins.hy3: init at 0.32.0
Date: Sun, 17 Dec 2023 17:14:42 +0000
Message-ID: <265288.rc1429215612@nixpkgs.nixlore.dev>
In-Reply-To: <265288.patch.8222fa33b338@nixpkgs.nixlore.dev>
References: <265288@nixpkgs.nixlore.dev> <265288.patch.8222fa33b338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265288#discussion_r1429215612
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland/plugins.nix b/pkgs/applications/window-managers/hyprwm/hyprland/plugins.nix
> @@ -0,0 +1,51 @@
> [...]
> +        longDescription = (args.meta.lonqDescription or "") +
> +          "\n\nPlugins can be installed via a plugin entry in the Hyprland NixOS or Home Manager options.";
> +      };
> +    });
> +
> +  plugins = {
> +    hy3 = { fetchFromGitHub, cmake, hyprland }:
> +      mkHyprlandPlugin {

```suggestion
      mkHyprlandPlugin rec {
```

to fix ofborg
