From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need to export NIX_XDG_DESKTOP_PORTAL_DIR to user systemd environment under sway too
Date: Wed, 20 Nov 2024 14:54:37 +0000
Message-ID: <357464.c2488799218@nixpkgs.nixlore.dev>
In-Reply-To: <357464@nixpkgs.nixlore.dev>
References: <357464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357464#issuecomment-2488799218
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gather you are saying that when you run
```
$ systemctl --user show-environment
```
you see
```
NIX_XDG_DESKTOP_PORTAL_DIR=/run/current-system/sw/share/xdg-desktop-portal/portals
```
in the list somehow?
