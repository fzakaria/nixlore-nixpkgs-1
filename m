From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprlandPlugins: init upstream hyprland-plugins at 0.41.1, hy3: 0.41.0 -> 0.41.1
Date: Sat, 22 Jun 2024 18:51:42 +0000
Message-ID: <321575.rc1649769471@nixpkgs.nixlore.dev>
In-Reply-To: <321575.rc1649768578@nixpkgs.nixlore.dev>
References: <321575@nixpkgs.nixlore.dev> <321575.rc1649768578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321575#discussion_r1649769471
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprland-plugins.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprland-plugins.nix
> @@ -0,0 +1,49 @@
> [...]
> +              repo = "hyprland-plugins";
> +              rev = "d92d9d6cd93b731143119cbcab54dcc7a0481131";
> +              hash = "sha256-Bw3JRBUZg2kmDwxa/UHvD//gGcNjbftTj2MSeLvx1q8=";
> +            };
> +          in
> +          mkHyprlandPlugin hyprland {
> +            pluginName = name;
> +            inherit (hyprland) version;

Yup, you're right. I just made the v0.41.1 tag and changed the code here to point to it. Version is also a separate key now.
