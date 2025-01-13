From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-gnome: add missing nautilus dependency
Date: Mon, 13 Jan 2025 07:30:26 +0000
Message-ID: <360101.c2586379023@nixpkgs.nixlore.dev>
In-Reply-To: <360101@nixpkgs.nixlore.dev>
References: <360101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360101#issuecomment-2586379023
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For non-GNOME users who are using `xdg-desktop-portal-gnome`, such as myself using [Niri](https://github.com/YaLTeR/niri/wiki/Important-Software#portals), I encountered this issue because Nautilus was not installed.

@rebmit In the case of Niri, you can try this without installing nautilus:

```
xdg.portal.config.niri."org.freedesktop.impl.portal.FileChooser" = "gtk";
```
