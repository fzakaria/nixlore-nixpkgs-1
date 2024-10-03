From: "21paradox" <21paradox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/installer/cd-dvd: loadfont check before gfxterm init, to prevent crash in nonuefi graphic card platform
Date: Thu, 03 Oct 2024 01:26:21 +0000
Message-ID: <345984.c2390318171@nixpkgs.nixlore.dev>
In-Reply-To: <345984@nixpkgs.nixlore.dev>
References: <345984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345984#issuecomment-2390318171
X-GitHub-Login: 21paradox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait, so the whole problem is just the _size_ of the font file? How did you determine that? I wonder if we can just fix that instead of doing stuff like this.

there is a  hotkey code logic , press g and it will force to loadfont and use gfxterm , i have screenshot on this error

https://github.com/NixOS/nixpkgs/blob/3291e126368c5ea7957dda12d9e7d593de618ca1/nixos/modules/installer/cd-dvd/iso-image.nix#L344-L348

i think we should not put too many ui customazion/font/images on grub especially for old hardwares
