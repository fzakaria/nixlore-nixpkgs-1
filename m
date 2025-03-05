From: "svobot" <svobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus: Can't open files
Date: Wed, 05 Mar 2025 13:50:08 +0000
Message-ID: <379277.c2701003232@nixpkgs.nixlore.dev>
In-Reply-To: <379277@nixpkgs.nixlore.dev>
References: <379277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379277#issuecomment-2701003232
X-GitHub-Login: svobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you. Adding `exec ${pkgs.dbus}/bin/dbus-update-activation-environment --systemd PATH` to my `wayland.windowManager.sway.extraConfig` fixes the issue. (Using `XDG_DATA_DIRS` didn't work.)

I guess knowing what broke will remain a mystery.
