From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.47.2 -> 0.48.0
Date: Sun, 23 Mar 2025 17:22:11 +0000
Message-ID: <392436.c2746322165@nixpkgs.nixlore.dev>
In-Reply-To: <392436@nixpkgs.nixlore.dev>
References: <392436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392436#issuecomment-2746322165
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure whether this is needed anymore, since `wayland-scanner` is only really needed for `wayland.xml`, which is platform-independent. In that case, we could move `wayland-scanner` to `buildInputs`.

This was added by @uninsane at https://github.com/NixOS/nixpkgs/commit/12cb9a84b69d57630267a3b394af007566653105.

https://github.com/NixOS/nixpkgs/blob/aa0a93a0edf7dc59449e5cbc8d5c632280652dee/pkgs/by-name/hy/hyprland/package.nix#L106-L109
