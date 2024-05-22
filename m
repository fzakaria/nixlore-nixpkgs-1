From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.40.0-unstable-2024-05-12 -> 0.40.0-unstable-2024-05-05, hyprwayland-scanner: 0.3.8 -> 0.3.4
Date: Wed, 22 May 2024 11:33:11 +0000
Message-ID: <313498.c2124571484@nixpkgs.nixlore.dev>
In-Reply-To: <313498@nixpkgs.nixlore.dev>
References: <313498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313498#issuecomment-2124571484
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since `hyprwayland-scanner` is already in `pkgs/by-name`, can you move `hyprland` to it too?

No reason to, since it will be automatically migrated with the majority of packages. `hyprwayland-scanner` is a new package, thus it was required to place it in `pkgs/by-name`.
