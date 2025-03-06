From: "BlueskyFR" <BlueskyFR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flameshot is broken on wlroots-based compositors because USE_WAYLAND_GRIM is not set.
Date: Thu, 06 Mar 2025 19:27:22 +0000
Message-ID: <292700.c2704754616@nixpkgs.nixlore.dev>
In-Reply-To: <292700@nixpkgs.nixlore.dev>
References: <292700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292700#issuecomment-2704754616
X-GitHub-Login: BlueskyFR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried the nixpkgs current using Hyprland, and `flameshot gui` just returns with a non-zero exit code, don't know what's happening...

The above overlay works though, but the screen selection is zoomed compared to what's actually displayed on-screen.

So no fix for now.
