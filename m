From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep.libobjc2: 2.1 -> 2.2.1
Date: Fri, 26 Jul 2024 19:26:41 +0000
Message-ID: <330159.r2202604786@nixpkgs.nixlore.dev>
In-Reply-To: <330159@nixpkgs.nixlore.dev>
References: <330159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330159#pullrequestreview-2202604786
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 330159` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- bottles
- bottles-unwrapped
- datalad
- datalad.dist
- openvpn-auth-ldap

  29 packages built:

- bookworm
- facetimehd-calibration
- gnustep.back
- gnustep.base
- gnustep.base.dev
- gnustep.base.lib
- gnustep.gorm
- gnustep.gui
- gnustep.gworkspace
- gnustep.libobjc
- gnustep.make
- gnustep.projectcenter
- gnustep.system_preferences
- hopper
- libsForQt5.ark (plasma5Packages.ark)
- libsForQt5.ark.dev (plasma5Packages.ark.dev)
- owl-compositor
- patool
- patool.dist
- pikopixel
- portmod
- portmod.dist
- sogo
- sope
- unar
- unrar-wrapper
- unrar-wrapper.dist
- xarchiver
- yazi

The GNUstep stuff works and build errors seem unrelated, looks good to me.

Reviewed-by: dblsaiko <dblsaiko@users.noreply.github.com>
