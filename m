From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [regression] GNOME 47: XKB `caps:backspace` is broken
Date: Tue, 04 Mar 2025 05:48:13 +0000
Message-ID: <362118.c2696290292@nixpkgs.nixlore.dev>
In-Reply-To: <362118@nixpkgs.nixlore.dev>
References: <362118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362118#issuecomment-2696290292
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was actually [this bug](https://gitlab.freedesktop.org/xkeyboard-config/xkeyboard-config/-/issues/490) that came with a new xkeyboard-config, & I can confirm I managed to fix it by applying the bugfix [here](https://gitlab.freedesktop.org/xkeyboard-config/xkeyboard-config/-/commit/58cbc818e0e4c61490b62082dca9f2349a267cfa). Apparently this bug seems to affect anyone who had Colemak-DH in their keyboard layout settings (not even active, just added) with `caps:backspace`.

Any chance this patch can be picked up downstream before a new xkeyboard-config release?
