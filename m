From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] [Backport release-23.11]: cargo-* tools updates
Date: Sat, 23 Mar 2024 08:16:15 +0000
Message-ID: <298302.c2016407333@nixpkgs.nixlore.dev>
In-Reply-To: <298302@nixpkgs.nixlore.dev>
References: <298302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298302#issuecomment-2016407333
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 298302` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- cargo-binstall
- cargo-chef
- cargo-component
- cargo-deny
- cargo-semver-checks
- cargo-show-asm
- cargo-shuttle
- cargo-tally
- cargo-udeps

  10 packages built:

- cargo-audit
- cargo-c
- cargo-codspeed
- cargo-cyclonedx
- cargo-generate
- cargo-llvm-cov
- cargo-nextest
- cargo-tauri
- cargo-whatfeatures
- cargo-zigbuild
