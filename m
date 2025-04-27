From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rofi and rofi-wayland: Regression: Alt key not working in keybinds.
Date: Sun, 27 Apr 2025 22:04:00 +0000
Message-ID: <402031.c2833660643@nixpkgs.nixlore.dev>
In-Reply-To: <402031@nixpkgs.nixlore.dev>
References: <402031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402031#issuecomment-2833660643
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately not. I've read release notes up and down several times, but nothing seems to be related to my problem. I'm debugging the problem with `xkbcli interactive-wayland` and `xkbcli interactive-evdev --rules ... --layout ... --variant ... --options ...` and I can observe that key presses are interpreted differently when using old and new libxkbcommon versions. Do you also see some difference when you press `Alt+b`?
