From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlandPlugins.hyprsplit: init at 0.43.0
Date: Sat, 28 Sep 2024 18:35:20 +0000
Message-ID: <342075.rc1779731540@nixpkgs.nixlore.dev>
In-Reply-To: <342075.rc1779725028@nixpkgs.nixlore.dev>
References: <342075@nixpkgs.nixlore.dev> <342075.rc1779725028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342075#discussion_r1779731540
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprsplit.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprsplit.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +  ];
> +
> +  dontStrip = true;

I thought that because of their nature of plugins it was mandatory to not strip the output lib but it seems I was wrong as it works even when doing it. so corrected.
