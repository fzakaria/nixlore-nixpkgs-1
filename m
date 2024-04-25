From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland: 0.38.1 -> 0.39.1
Date: Thu, 25 Apr 2024 13:01:13 +0000
Message-ID: <304725.c2077127223@nixpkgs.nixlore.dev>
In-Reply-To: <304725@nixpkgs.nixlore.dev>
References: <304725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304725#issuecomment-2077127223
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leiserfg @wineee suggested we build the submodules directly instead of patching the build and using overridden derivations. But that doesn't work, as can be seen in my previous comment.

I plan on using [CMake instead of Meson for the Nix build](https://github.com/hyprwm/Hyprland/pull/5667), so we can merge this PR as is currently, and figure out the details later.
