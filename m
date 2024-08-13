From: "soispha" <soispha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Tue, 13 Aug 2024 09:58:08 +0000
Message-ID: <277531.rc1715020585@nixpkgs.nixlore.dev>
In-Reply-To: <277531.rc1477351615@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev> <277531.rc1477351615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1715020585
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/portals/termfilechooser.nix b/nixos/modules/config/xdg/portals/termfilechooser.nix

I've added a warning with a code example to the enable option to help remedy this problem, as we can't set the option in the module, not knowing which wm/de the user actually uses.
