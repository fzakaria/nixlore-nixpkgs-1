From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deprecate pkgs.light?
Date: Sun, 22 Feb 2026 14:32:37 +0000
Message-ID: <354405.c3941063254@nixpkgs.nixlore.dev>
In-Reply-To: <354405@nixpkgs.nixlore.dev>
References: <354405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354405#issuecomment-3941063254
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bonus points if there are alternatives packaged in Nixpkgs.

there is at least `brightnessctl`

> Do we even have modules for other backlight utilities?

the entire module functionality is just to add the program to `systemPackages` (to populate PATH) and `udev.packages` (to apply the packaged rules, which all of them carry), maybe also copy the `actkbd` setup from the `light` module and adjust the commands (I'm personally not a fan of it, but anyway), so it IS doable
