From: "Schneegans" <Schneegans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Package_request:_kando_=F0=9F=A5=A7_The_Cross-Platform_Pie_?= =?utf-8?q?Menu.?=
Date: Tue, 27 Aug 2024 03:28:55 +0000
Message-ID: <297267.c2311497559@nixpkgs.nixlore.dev>
In-Reply-To: <297267@nixpkgs.nixlore.dev>
References: <297267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297267#issuecomment-2311497559
X-GitHub-Login: Schneegans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Finally got it to compile from source, though it looks a bit buggy for me (I'm using i3 as the wm, probably that's the issue)

On i3 you'll need a compositor for Kando to look good. Else the transparent background will be black.

> Sweet, this works fine. Got Kando up and running on my install of KDE Plasma. It's just currently missing a shortcut, but I'd imagine that the reason why it doesn't have that is because of how nix-shell functions.

Are you using Wayland? If so, you'll need to configure the hotkey in KWin's global shortcut settings. See the [platform-notes of Kando](https://github.com/kando-menu/kando/blob/main/docs/installing.md#platform-specific-notes). On X11, it should be possible to adjust the hotkey in the settings of Kando.

Edit: I just looked at your PR. This looks like an awful lot of fiddling around to get this working. Thanks a ton! I'll try to not change much to the build system in the future :wink:
