From: "nadiaholmquist" <nadiaholmquist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newlib: Apply patch to fix targeting MIPS
Date: Thu, 15 May 2025 11:51:25 +0000
Message-ID: <407132.c2883545745@nixpkgs.nixlore.dev>
In-Reply-To: <407132@nixpkgs.nixlore.dev>
References: <407132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407132#issuecomment-2883545745
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to work at least when using the toolchain to target the Nintendo 64.

If you want, you can test it with a flake-based setup for the libdragon toolchain I have been messing with by doing `nix develop github:nadiaholmquist/libdragon-flake --override-input nixpkgs github:NixOS/nixpkgs/refs/pull/407132/merge` and building the examples from [libdragon's unstable branch](https://github.com/DragonMinded/libdragon/tree/unstable/examples).
