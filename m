From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyprland: `xwayland` is still a dependency with `programs.hyprland.xwayland.enable = false;`
Date: Wed, 27 Mar 2024 11:20:14 +0000
Message-ID: <299433.c2022524271@nixpkgs.nixlore.dev>
In-Reply-To: <299433@nixpkgs.nixlore.dev>
References: <299433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299433#issuecomment-2022524271
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How are you checking?

I've built `hyprland.override {enableXWayland = false;}` and ran `nix-tree` on it, and `xwayland` does not show up in the dependencies.
