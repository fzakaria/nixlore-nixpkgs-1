From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: OpenSUSE patched KDE Firefox
Date: Wed, 01 Nov 2023 16:07:38 +0000
Message-ID: <264491.c1789230719@nixpkgs.nixlore.dev>
In-Reply-To: <264491@nixpkgs.nixlore.dev>
References: <264491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264491#issuecomment-1789230719
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be already [enabled by default](https://github.com/NixOS/nixpkgs/blob/0cbe9f69c234a7700596e943bfae7ef27a31b735/nixos/modules/services/x11/desktop-managers/plasma5.nix#L373-L374) if `services.xserver.desktopManager.plasma5.enable = true`.
