From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tuxedo-drivers: init at 4.6.1
Date: Sun, 01 Sep 2024 15:18:42 +0000
Message-ID: <293017.c2323390529@nixpkgs.nixlore.dev>
In-Reply-To: <293017@nixpkgs.nixlore.dev>
References: <293017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293017#issuecomment-2323390529
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CutestNekoAqua I cloned your fork, switched to the `tuxedo-drivers-init` then merged in the latest upstream/master locally (Fixing conflicts)
Afterwards I applied the change proposed by @xaverdh  and only then the build succeeded. I'll keep my system on this branch to see if I uncover any bugs.

Regarding the keyboard backlight: Gnome does support brightness level and on/off, but not change of color. Tailor does not support setting the backlight at all. The Fn hotkeys for on/off also work, together with the brightness adjustment, I don't know if there is a hotkey for changing the color. Maybe the only way to do it with this setup is using kernel params: https://nixos.wiki/wiki/TUXEDO_Devices
