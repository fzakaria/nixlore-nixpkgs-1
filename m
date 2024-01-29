From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS with systemd-boot results in "security hole" warnings
Date: Mon, 29 Jan 2024 09:16:52 +0000
Message-ID: <279362.c1914272040@nixpkgs.nixlore.dev>
In-Reply-To: <279362@nixpkgs.nixlore.dev>
References: <279362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279362#issuecomment-1914272040
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not aware of any encrypted storage drivers for UEFI.

FWIW, Grub does support encrypting the boot partition, for the hyper paranoid. I've done it before along with secureboot to prevent the possibility of an evil maid attack.
