From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Wed, 19 Jun 2024 07:35:42 +0000
Message-ID: <307068.c2177967144@nixpkgs.nixlore.dev>
In-Reply-To: <307068@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#issuecomment-2177967144
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It builds in-tree but not when overlayed in my nixos configuration.

What does this mean exactly?  You have to provide more details.   Did you rebase the PR And do a full rebuild? did you do a `systemd.package` ?  Did you use `nixpkgs.overlays`? If so; what nixpkgs version are you using?

FWIW I rebased the PR on `master` and `libusb` builds fine for me. Can't reproduce.

```
[arian@utm:/mnt/Projects/nixpkgs]$ nix-build -A libusb
/nix/store/s7xnjq2dz7znp0q0kp5p1b9b7ch2jz1y-libusb-1.0.27
```
