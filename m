From: "soispha" <soispha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Wed, 14 Aug 2024 15:37:55 +0000
Message-ID: <277531.rc1717162147@nixpkgs.nixlore.dev>
In-Reply-To: <277531.rc1477351615@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev> <277531.rc1477351615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1717162147
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/portals/termfilechooser.nix b/nixos/modules/config/xdg/portals/termfilechooser.nix

That sounds like a good idea (although we theoretically could accept a list of wm names and active the portal for the automatically). I'm however not so sure why the [wlr portal](https://github.com/NixOS/nixpkgs/blob/4a92571f9207810b559c9eac203d1f4d79830073/nixos/modules/config/xdg/portals/wlr.nix#L57) doesn't do something like this already.
