From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 550.142 -> 570.124.04
Date: Mon, 03 Mar 2025 22:37:02 +0000
Message-ID: <385604.c2695725224@nixpkgs.nixlore.dev>
In-Reply-To: <385604@nixpkgs.nixlore.dev>
References: <385604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385604#issuecomment-2695725224
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> KiCAD and Prusa Slicer crash on startup with this PR. I've cherry-picked the [d46c531](https://github.com/NixOS/nixpkgs/commit/d46c531d3ca670c8b89efb9d98e3b78263121d49) commit, so it's the only difference.

I've got this PR running on my `nixos-24.11` machine. I can't reproduce this with either `nixpkgs#kicad-small` or `nixpkgs#prusa-slicer`.
