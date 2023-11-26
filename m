From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlandPlugins.hy3: init at 0.32.0
Date: Sun, 26 Nov 2023 08:47:34 +0000
Message-ID: <265288.rc1405356221@nixpkgs.nixlore.dev>
In-Reply-To: <265288.rc1405299099@nixpkgs.nixlore.dev>
References: <265288@nixpkgs.nixlore.dev> <265288.rc1405299099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265288#discussion_r1405356221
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

I don't think so. Especially because I removed the concatenation of nativeBuildInputs of hyprland in the function.
