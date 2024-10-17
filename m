From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to open link in plex-desktop
Date: Thu, 17 Oct 2024 13:09:55 +0000
Message-ID: <349158.c2419506372@nixpkgs.nixlore.dev>
In-Reply-To: <349158@nixpkgs.nixlore.dev>
References: <349158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349158#issuecomment-2419506372
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    xdgOpenUsePortal = true;
  };
```
Here's the full snippet I use to make links work on Hyprland. You may need to reboot for the change to take effect.

It does seem like this is something else though, I'll see if I can find out why this might be happen.
