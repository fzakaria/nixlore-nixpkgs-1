From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hyprland: 0.40.0-unstable-2024-05-05 -> 0.41.1; hyprwayland-scanner: 0.3.4 -> 0.3.10; hyprlandPlugins.hy3: 0.40.0 -> 0.41.0; hyprutils: init at 0.1.2
Date: Sat, 15 Jun 2024 11:24:18 +0000
Message-ID: <319131.rc1641054505@nixpkgs.nixlore.dev>
In-Reply-To: <319131.rc1641046189@nixpkgs.nixlore.dev>
References: <319131@nixpkgs.nixlore.dev> <319131.rc1641046189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319131#discussion_r1641054505
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix

Well since I moved Hyprland package out  to by-name already, it made sense to move/rename the plugins file appropriately. 

The plugins directory is called recursively in `all-packages`, so I am not sure if it's possible to automatically migrate it without changing the structure. 

https://github.com/NixOS/nixpkgs/blob/2d88a5f17a118bbb3e4663196931b98df3321c81/pkgs/top-level/all-packages.nix#L5512
