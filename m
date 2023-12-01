From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlandPlugins.hy3: init at 0.32.0
Date: Fri, 01 Dec 2023 22:16:55 +0000
Message-ID: <265288.rc1412620565@nixpkgs.nixlore.dev>
In-Reply-To: <265288.rc1412603000@nixpkgs.nixlore.dev>
References: <265288@nixpkgs.nixlore.dev> <265288.rc1412603000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265288#discussion_r1412620565
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland/plugins.nix b/pkgs/applications/window-managers/hyprwm/hyprland/plugins.nix
> @@ -0,0 +1,52 @@
> [...]
> +        src = fetchFromGitHub {
> +          owner = "outfoxxed";
> +          repo = "hy3";
> +          rev = "hl${hyprland.version}";
> +          hash = "sha256-j49bEOLjBa1CH2gTwM+A2Edrw/GspE2m8q1teAn6SuQ=";
> +        };
> +
> +        nativeBuildInputs = [ cmake pkg-config ];

you were right fixed
