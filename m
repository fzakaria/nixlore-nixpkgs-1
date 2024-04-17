From: "meirisoda" <meirisoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty 0.34.0 causing segfault on Hyprland (unstable)
Date: Wed, 17 Apr 2024 15:36:26 +0000
Message-ID: <304662.c2061578928@nixpkgs.nixlore.dev>
In-Reply-To: <304662@nixpkgs.nixlore.dev>
References: <304662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304662#issuecomment-2061578928
X-GitHub-Login: meirisoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having a difficult time getting the flake to work using [this](https://wiki.hyprland.org/Nix/Hyprland-on-Home-Manager/) - my Hyprland config is in home-manager, and following the instructions on the link above returns `error: The option `wayland' does not exist. Definition values:`, referencing the Hyprland flake.nix. It seems there was another person with this issue but can't seem to find a way to resolve it smoothly.
