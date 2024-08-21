From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.latest: 555.58.02 -> 560.35.03
Date: Wed, 21 Aug 2024 18:03:34 +0000
Message-ID: <336334.c2302667517@nixpkgs.nixlore.dev>
In-Reply-To: <336334@nixpkgs.nixlore.dev>
References: <336334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336334#issuecomment-2302667517
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work fine (as fine as Nvidia can anyway).

Non-blockers:
- Electron still has graphical glitches and flickering on wlroots compositors and Hyprland. Not on Gnome or KDE, though my testing might not have been sufficient.
- I'm still affected by #325376 and #325378 with `open = true`.
