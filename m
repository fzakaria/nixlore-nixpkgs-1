From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11-555.58.02-6.9.9.drv
Date: Sun, 14 Jul 2024 15:56:02 +0000
Message-ID: <327116.c2227394530@nixpkgs.nixlore.dev>
In-Reply-To: <327116@nixpkgs.nixlore.dev>
References: <327116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327116#issuecomment-2227394530
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for quick response! Can this be connected with the fact that I didn't enable X11 but only wayland?
> 
> If not what else can I do to identify the problem?

No, the failure is happening way before the nixos configuration becomes relevant.

Two things you can try is:
1. `nix store verify --all` to check that nothing in your nix store is corrupted
2. trying the build again and seeing if the failure is consistent, but considering it involves a segfault I doubt that.
