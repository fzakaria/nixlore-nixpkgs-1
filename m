From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlandPlugins.hyprsplit: init at 0.43.0
Date: Sat, 28 Sep 2024 17:54:03 +0000
Message-ID: <342075.rc1779725163@nixpkgs.nixlore.dev>
In-Reply-To: <342075.patch.5d0617ac822c@nixpkgs.nixlore.dev>
References: <342075@nixpkgs.nixlore.dev> <342075.patch.5d0617ac822c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342075#discussion_r1779725163
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprsplit.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprsplit.nix
> @@ -0,0 +1,36 @@
> [...]
> +}:
> +mkHyprlandPlugin hyprland rec {
> +  pluginName = "hyprsplit";
> +  version = "0.43.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "shezdy";
> +    repo = "${pluginName}";

```suggestion
    repo = "hyprsplit";
```

always and always use the repo name explicitly.
