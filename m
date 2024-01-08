From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamescope: 3.12.5 -> 3.13.19
Date: Mon, 08 Jan 2024 07:11:12 +0000
Message-ID: <271422.c1880481734@nixpkgs.nixlore.dev>
In-Reply-To: <271422@nixpkgs.nixlore.dev>
References: <271422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271422#issuecomment-1880481734
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm I'm not seeing it but may be missing it. Can you confirm?

I checked yesterday and the `lib` output had the vulkan layer and manifest as expected

> I'm unsure how to build a package in nixpkgs so I can poke through the derivation :( I tried `nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'`

Try either `nix build .#gamescope.lib` (if you have nix-command and flakes enabled) or `nix-build -A gamescope.lib` in the repo
