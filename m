From: "MOHENOO" <MOHENOO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plex-desktop: Unable to utilize hardware acceleration for decoding
Date: Fri, 17 Jul 2026 00:46:50 +0000
Message-ID: <379807.c4997890980@nixpkgs.nixlore.dev>
In-Reply-To: <379807@nixpkgs.nixlore.dev>
References: <379807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379807#issuecomment-4997890980
X-GitHub-Login: MOHENOO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not immediately able to reproduce this on Hyprland. There is a PR that's meant to fix some issues with hardware decoding. I would recommend trying [#528535](https://github.com/NixOS/nixpkgs/pull/528535) to see if this helps.我目前无法在 Hyprland 上重现此问题。有一个 PR 旨在修复硬件解码方面的一些问题。我建议您尝试使用 [#528535](https://github.com/NixOS/nixpkgs/pull/528535) ，看看是否有效。
> 
> export NIXPKGS_ALLOW_UNFREE=1
> nix run github:samhatter/nixpkgs/plex-desktop-disabling-bundled-gmmlib#plex-desktop --impure

I’m seeing the same warning, and it still doesn’t work. I’m wondering if it might be related to the fact that I’m using an NVIDIA GPU.
