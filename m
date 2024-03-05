From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acsccid-1.1.8 driver for 072F/9000 (ACS ACR38U) card reader only works in debian-latest distrobox container, but not in NixOS 24.05 host
Date: Tue, 05 Mar 2024 09:24:01 +0000
Message-ID: <290662.c1978305954@nixpkgs.nixlore.dev>
In-Reply-To: <290662@nixpkgs.nixlore.dev>
References: <290662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290662#issuecomment-1978305954
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

acsccid is already mentioned in my NixOS configuration:

NixOS configuration:
Following lines are enabled in my flake configuration:

services.pcscd.enable = true;
services.pcscd.plugins = [ pkgs.acsccid pkgs.ccid pkgs.libacr38u pkgs.scmccid ];

https://github.com/radareorg/acr is not the right repo, as acr refers to  "ACR: Auto Conf Replacement"  
See https://github.com/NixOS/nixpkgs/issues/290662#issuecomment-1977534684
