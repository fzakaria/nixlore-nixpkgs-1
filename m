From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprlandPlugins.hyprfocus: 0-unstable-2025-01-04 -> 0-unstable-2025-04-01
Date: Fri, 04 Apr 2025 23:33:02 +0000
Message-ID: <396134.rc2029548887@nixpkgs.nixlore.dev>
In-Reply-To: <396134.patch.e3f71c65605e@nixpkgs.nixlore.dev>
References: <396134@nixpkgs.nixlore.dev> <396134.patch.e3f71c65605e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396134#discussion_r2029548887
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprfocus.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprfocus.nix
> @@ -8,13 +8,13 @@
>  
>  mkHyprlandPlugin hyprland {
>    pluginName = "hyprfocus";
> -  version = "0-unstable-2025-01-04";
> +  version = "0-unstable-2025-04-05";

```suggestion
  version = "0-unstable-2025-04-01";
```
UTC for https://github.com/daxisunder/hyprfocus/commit/8061b05a04432da5331110e0ffaa8c81e1035725
