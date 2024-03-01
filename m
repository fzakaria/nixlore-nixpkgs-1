From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Modules are missing in Plasma 6
Date: Fri, 01 Mar 2024 22:19:05 +0000
Message-ID: <292665.c1974011590@nixpkgs.nixlore.dev>
In-Reply-To: <292665@nixpkgs.nixlore.dev>
References: <292665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292665#issuecomment-1974011590
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thats True but both packages are installed if I enable
`services.xserver.desktopManager.plasma6.enable = true;` (https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/x11/desktop-managers/plasma6.nix)
Am I right?
