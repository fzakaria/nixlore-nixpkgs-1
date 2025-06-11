From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: enable by default
Date: Wed, 11 Jun 2025 13:35:07 +0000
Message-ID: <415640.c2962741486@nixpkgs.nixlore.dev>
In-Reply-To: <415640@nixpkgs.nixlore.dev>
References: <415640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415640#issuecomment-2962741486
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Relevant PR for switching to `switch-to-configuration-ng` backend (written in Rust): #339727, it got merged during 24.11 cycle and should have been removed in 25.05 [as per the 24.11 release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md).

Since we are talking about deprecations that should be removed but haven't been yet, there is also the `mkPackageOptionMD`: https://github.com/NixOS/nixpkgs/blob/e78681fb0219da7677d5cf9744c1fd10f1f7eb29/lib/options.nix#L343-L348

CC @eclairevoyant.
