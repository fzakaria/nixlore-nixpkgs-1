From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] freerdp: 2.11.2 -> 2.11.5
Date: Sun, 21 Jan 2024 21:41:13 +0000
Message-ID: <282656.r1835457381@nixpkgs.nixlore.dev>
In-Reply-To: <282656@nixpkgs.nixlore.dev>
References: <282656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282656#pullrequestreview-1835457381
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks OK and release notes are reasonable.

https://github.com/FreeRDP/FreeRDP/releases/tag/2.11.5
https://github.com/FreeRDP/FreeRDP/releases/tag/2.11.4
https://github.com/FreeRDP/FreeRDP/releases/tag/2.11.3

Result of `nixpkgs-review pr 282656` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages built:

- brutespray
- budgie.budgie-control-center
- budgie.budgie-control-center.debug
- crowbar
- crowbar.dist
- freerdp (freerdpUnstable)
- gnome-connections
- gnome.gnome-control-center
- gnome.gnome-control-center.debug
- gnome.gnome-remote-desktop
- gtk-frdp
- guacamole-server
- libsForQt5.krdc (plasma5Packages.krdc)
- medusa
- medusa.man
- phosh
- phosh-mobile-settings
- remmina
- virt-manager-qt
- weston

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
