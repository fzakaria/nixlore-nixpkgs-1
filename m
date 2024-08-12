From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyprland: 0.41.2 -> 0.42.0; aquamarine: 0.2.0 -> 0.3.1
Date: Mon, 12 Aug 2024 12:29:00 +0000
Message-ID: <333074.rc1713661930@nixpkgs.nixlore.dev>
In-Reply-To: <333074.patch.18ec93f298b7@nixpkgs.nixlore.dev>
References: <333074@nixpkgs.nixlore.dev> <333074.patch.18ec93f298b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333074#discussion_r1713661930
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprland-plugins.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprland-plugins.nix

These should inherit the Hyprland `meta.platforms`
