From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: add an option to control the inclusion of xdg-desktop-portal-gtk
Date: Wed, 06 Nov 2024 22:06:24 +0000
Message-ID: <354021.c2460877158@nixpkgs.nixlore.dev>
In-Reply-To: <354021@nixpkgs.nixlore.dev>
References: <354021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354021#issuecomment-2460877158
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> or maybe even better, an `xdg.portal.gtk.enable` option

i think this is the place it makes the most sense, yeah. something like `xdg.portal.{gtk,gnome,kde,lxqt,...}.{enable,package}` would be the nicest way to actually be able to modify this, and have every compositor module hook up to these, preferring it over `extraPortals`.

that is, if it should be in nixpkgs at all. i'm not against the idea, but i also am not fully convinced. however, if it should be implemented, i think it makes sense to put into `xdg.portal.*`
