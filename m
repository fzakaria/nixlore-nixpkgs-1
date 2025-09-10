From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6: Application Menu Does not Refresh List when Applications added/removed
Date: Wed, 10 Sep 2025 04:26:59 +0000
Message-ID: <292632.c3273275205@nixpkgs.nixlore.dev>
In-Reply-To: <292632@nixpkgs.nixlore.dev>
References: <292632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292632#issuecomment-3273275205
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me, this issue still only applies to the `Favorites` in the Application Menu on NixOS Unstable. But neither running `rm ~/.cache/ksycoca*` nor `xdg-desktop-menu forceupdate` seems to help for me. 🤔

I don't know if you are having the same issue as me (what Red-M said last year). Have to restart plasmashell `sudo systemctl restart --machine=<user>@.host --user plasma-plasmashell.service` to fix the issue after a `nixos-rebuild switch`. Put in a bug report here: https://bugs.kde.org/show_bug.cgi?id=508368.

Even more surprising that this bug was reported nearly a decade ago and is still happening now: https://github.com/NixOS/nixpkgs/issues/10579.
