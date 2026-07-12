From: "Jack-Works" <Jack-Works@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Perlless Activation - Tracking Issue
Date: Sun, 12 Jul 2026 17:52:33 +0000
Message-ID: <267982.c4952171849@nixpkgs.nixlore.dev>
In-Reply-To: <267982@nixpkgs.nixlore.dev>
References: <267982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267982#issuecomment-4952171849
X-GitHub-Login: Jack-Works
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > is there any plan to let grub perlless? ([`nixos-26.05`/nixos/modules/system/boot/loader/grub/install-grub.pl](https://github.com/NixOS/nixpkgs/blob/nixos-26.05/nixos/modules/system/boot/loader/grub/install-grub.pl?rgh-link-date=2026-07-12T09%3A52%3A16.000Z))
> 
> I think the general recommendation is to not use grub.

Thank you for the reply! I wonder if grub is out of date/fashion or something?
I want to have bootloader themes, but I also want to keep my system image small (this is why I want perlless).
I investigated some other bootloaders: `systemd-boot` cannot be themed; `limine` can be themed, but the way it shows the menu is a little strange to me (not left-aligned); `rEFInd` is very cool but looks like it is focused on an icon-based menu, which may not work well for NixOS because NixOS may have 20 generations in the bootloader menu.
Is any modern recommendation, thanks! (btw I also let AI rewrite the `install-grub.pl` to a native package, so at least I can remove Perl on my side and still install grub.)
