From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jmeter: Fix white screen on launching jmeter gui
Date: Thu, 25 Jan 2024 23:20:47 +0000
Message-ID: <283713.c1911154330@nixpkgs.nixlore.dev>
In-Reply-To: <283713@nixpkgs.nixlore.dev>
References: <283713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283713#issuecomment-1911154330
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for your contribution, but I don't think it's necessary, setting `_JAVA_AWT_WM_NONREPARENTING` is valid for people with tilling windows, myself have it inside `environment.variables` to handle most Java GUI apps, take the issue in question (OP is using bspwm) or Sway entry on Arch Wiki (https://wiki.archlinux.org/title/sway) or our Sway module (https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/programs/wayland/sway.nix#L78) for example.

I am not sure of the implications if we set this globally, so I am closing this for now, if I am minstakely fell free to correct me.
