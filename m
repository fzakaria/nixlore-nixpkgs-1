From: "adamdicarlo0" <adamdicarlo0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: integrate with systemd
Date: Thu, 04 Jul 2024 01:37:07 +0000
Message-ID: <323670.rc1664969517@nixpkgs.nixlore.dev>
In-Reply-To: <323670.rc1660329945@nixpkgs.nixlore.dev>
References: <323670@nixpkgs.nixlore.dev> <323670.rc1660329945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323670#discussion_r1664969517
X-GitHub-Login: adamdicarlo0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/sway.nix b/nixos/modules/programs/wayland/sway.nix
> @@ -123,12 +123,23 @@ in
>              # Import the most important environment variables into the D-Bus and systemd
>              # user environments (e.g. required for screen sharing and Pinentry prompts):
>              exec dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY SWAYSOCK XDG_CURRENT_DESKTOP

Interesting point on the "if possible." OK, I agree, it sounds safer to leave it in!
