From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glfw: 3.3.10 -> 3.4
Date: Mon, 18 Mar 2024 01:19:27 +0000
Message-ID: <293296.c2002711493@nixpkgs.nixlore.dev>
In-Reply-To: <293296@nixpkgs.nixlore.dev>
References: <293296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293296#issuecomment-2002711493
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this makes me think you're still on xwayland, as that's a pretty well known issue there. could you confirm with the kwin debug console -- just as a sanity check?

Yeah the flickering occurs when I run Minecraft through XWayland specifically. But when I use the PR glfw and launch it with Wayland support, it just crashes with that window icon error. But when I use that `glfw-wayland-minecraft` package, it doesn't crash (as it launches in Wayland) and doesn't flicker at all and runs fine (except for that "cannot set cursor position" error that appears every time I interact with the menu while the game's running.

> [d691274](https://github.com/NixOS/nixpkgs/commit/d691274a972b3165335d261cc4671335f5c67de9) on nixos-unstable

Ah, it's probably time for me to update then. Gonna run that real quick.
