From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: add new implementation
Date: Sun, 02 Jun 2024 02:52:02 +0000
Message-ID: <308801.c2143675876@nixpkgs.nixlore.dev>
In-Reply-To: <308801@nixpkgs.nixlore.dev>
References: <308801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308801#issuecomment-2143675876
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now just [`install-grub.pl`](https://github.com/NixOS/nixpkgs/blob/b1eff03c35aa7c90ab3a4d9f6ef297dae5fba37b/nixos/modules/system/boot/loader/grub/install-grub.pl) has to go!

Well, I just made a WIP port of `install-grub.pl` (also in Rust) in one (very productive) Saturday: https://github.com/pluiedev/install-grub
I'll try to figure out if I can get some inputs to test this script with tomorrow, which could be a bit challenging since I don't use GRUB myself ;)
