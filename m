From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirtd NSS module not working (nscd, nsncd, libnss, libc)
Date: Sun, 23 Jun 2024 21:37:58 +0000
Message-ID: <322022.c2185330721@nixpkgs.nixlore.dev>
In-Reply-To: <322022@nixpkgs.nixlore.dev>
References: <322022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322022#issuecomment-2185330721
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. FWIW, it works for me on `nixos-unstable` (I use it with `enableGuest` regularly) but it's likely that I've done it wrong and it's only working by accident on my machines. I did modify [the libvirt NixOS test](https://github.com/NixOS/nixpkgs/blob/412543ddd83f4ee235ee32772afc19483aaf83ab/nixos/tests/libvirtd.nix) to make use of the NSS module as well, to help ensure it does not accidentally break.

I wonder how this can be reliably reproduced.
