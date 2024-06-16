From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hyprland: 0.40.0-unstable-2024-05-05 -> 0.41.1; hyprwayland-scanner: 0.3.4 -> 0.3.10; hyprlandPlugins.hy3: 0.40.0 -> 0.41.0; hyprutils: init at 0.1.2
Date: Sun, 16 Jun 2024 14:00:50 +0000
Message-ID: <319131.rc1641872179@nixpkgs.nixlore.dev>
In-Reply-To: <319131.rc1641046189@nixpkgs.nixlore.dev>
References: <319131@nixpkgs.nixlore.dev> <319131.rc1641046189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319131#discussion_r1641872179
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix

@fufexan is this blocked? If not I'd like to see it merged. 

Migrating the plugins to `by-name` the "actual" way would not be feasible due to the nature of the plugins derivation. 

Since hyprutils is not on Nixpkgs yet, I can't use `nixpkgs.follows` for Hyprland flake input!
