From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlandPlugins.hy3: init at 0.32.0
Date: Sun, 26 Nov 2023 02:19:35 +0000
Message-ID: <265288.rc1405298818@nixpkgs.nixlore.dev>
In-Reply-To: <265288.patch.8222fa33b338@nixpkgs.nixlore.dev>
References: <265288@nixpkgs.nixlore.dev> <265288.patch.8222fa33b338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265288#discussion_r1405298818
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland/plugins.nix b/pkgs/applications/window-managers/hyprwm/hyprland/plugins.nix
> @@ -0,0 +1,52 @@
> [...]
> +      pname = "${pluginName}";
> +      nativeBuildInputs = a.nativeBuildInputs or [ ];
> +      buildInputs = [ hyprland ]
> +        ++ hyprland.buildInputs
> +        ++ (a.buildInputs or [ ]);
> +      meta = a.meta // {
> +        description = a.meta.description ++
> +          "\n\nPlugins can be installed via a plugin entry in the hyprland or home-manager config.";

```suggestion
          "\n\nPlugins can be installed via a plugin entry in the Hyprland NixOS or Home Manager options.";
```
