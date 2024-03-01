From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-disk-image.nix: fix systemd-boot-builder clobbering /homeless-shelter
Date: Fri, 01 Mar 2024 15:06:27 +0000
Message-ID: <292561.c1973357636@nixpkgs.nixlore.dev>
In-Reply-To: <292561@nixpkgs.nixlore.dev>
References: <292561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292561#issuecomment-1973357636
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Replace the `nix-env --list-generations` call in `systemd-boot-builder.py` with a `ls /nix/var/nix/profiles/system` call?
> 
> 
> 
> This is what lanzaboote does. @JulienMalka do you have an opinion?

Such a change would be fine by me :)
