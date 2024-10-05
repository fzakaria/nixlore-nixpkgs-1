From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal-gtk is broken when installed alongside gnome and used outside of gnome
Date: Sat, 05 Oct 2024 22:11:59 +0000
Message-ID: <334260.c2395211305@nixpkgs.nixlore.dev>
In-Reply-To: <334260@nixpkgs.nixlore.dev>
References: <334260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334260#issuecomment-2395211305
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is probably that there are duplicated entries in xdg.portal.extraPortals which then fail to symlink in https://github.com/NixOS/nixpkgs/blob/3a8cd368bba4d3bfecf2df1425b948bff153b442/nixos/lib/systemd-lib.nix#L257
