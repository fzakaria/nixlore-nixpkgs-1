From: "thyol" <thyol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deja-dup unable to open webbrowser
Date: Sat, 22 Jun 2024 16:22:13 +0000
Message-ID: <321041.c2184088542@nixpkgs.nixlore.dev>
In-Reply-To: <321041@nixpkgs.nixlore.dev>
References: <321041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321041#issuecomment-2184088542
X-GitHub-Login: thyol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! It was indeed not a bug in deja-dup module, but with my sway config.

```
dbus-update-activation-environment --systemd XDG_CURRENT_DESKTOP=sway --all
systemctl --user import-environment PATH
systemctl --user restart xdg-desktop-portal.service
```
