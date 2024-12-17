From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] hyprland: 0.45.2 -> 0.46.1; hyprland-plugins.*: version bumps and update script tweaks
Date: Tue, 17 Dec 2024 16:47:29 +0000
Message-ID: <365776.c2549005953@nixpkgs.nixlore.dev>
In-Reply-To: <365776@nixpkgs.nixlore.dev>
References: <365776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365776#issuecomment-2549005953
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@khaneliman could you also make a change in `mkHyprlandPlugins`? This line should actually be `hyprland.stdenv.mkDerivation`:
https://github.com/NixOS/nixpkgs/blob/2d56a4c4cedd050b5a0384080903c25d2806073c/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix#L12

I've only noticed it now that hyprland-plugins upstream fails to build even though the dependencies are correct.
