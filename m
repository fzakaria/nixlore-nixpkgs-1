From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Thu, 27 Jun 2024 06:40:56 +0000
Message-ID: <277531.rc1656543176@nixpkgs.nixlore.dev>
In-Reply-To: <277531.rc1477351615@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev> <277531.rc1477351615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1656543176
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/portals/termfilechooser.nix b/nixos/modules/config/xdg/portals/termfilechooser.nix

Sorry, but I would say having an option that is broken out of the box [^1] does add confusion, which qualifies as making stuff harder.

But if anyone is else is comfortable merging this 3+ years unmaintained abandonware that requires essentially maintaining a downstream fork in Nixpkgs, they can feel free.

[^1]: Generally, an `enable` option is expected to enable software. In this case, it won’t do anything until you [remove all XDG portals with alphabetically lower name](https://github.com/GermainZ/xdg-desktop-portal-termfilechooser/issues/3#issuecomment-1314035579), or enable it for your desktop using XDG portal config (which the upstream docs say nothing about because the project was abandoned before this became an option).
