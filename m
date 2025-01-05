From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Nvidia X11
Date: Sun, 05 Jan 2025 21:34:17 +0000
Message-ID: <371259.c2571757649@nixpkgs.nixlore.dev>
In-Reply-To: <371259@nixpkgs.nixlore.dev>
References: <371259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371259#issuecomment-2571757649
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nvidia-x11-555.58.02-6.12.8

I can't find any driver definition for revision 555 in `master` or `nixos-24.11`. So you must have defined your own driver derivation.

It basically is too old and doesn't support linux 6.12, so you will either need to upgrade your driver or downgrade the kernel version until you can upgrade your driver.
