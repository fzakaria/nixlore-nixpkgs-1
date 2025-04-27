From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rofi and rofi-wayland: Regression: Alt key not working in keybinds.
Date: Sun, 27 Apr 2025 19:59:15 +0000
Message-ID: <402031.c2833617057@nixpkgs.nixlore.dev>
In-Reply-To: <402031@nixpkgs.nixlore.dev>
References: <402031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402031#issuecomment-2833617057
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you use custom XKB configuration (e.g. in `~/.config/xkb`)? I'm also observing some issues that might be related to `libxkbcommon` update. In my case, my custom keyboard layout configured in `~/.config/xkb` no longer works so I wonder whether the reason is the same as in your case or not.
