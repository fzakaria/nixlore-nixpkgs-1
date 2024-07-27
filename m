From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [Backport 24.05]: cargo tools updates
Date: Sat, 27 Jul 2024 09:27:40 +0000
Message-ID: <330365.c2254091442@nixpkgs.nixlore.dev>
In-Reply-To: <330365@nixpkgs.nixlore.dev>
References: <330365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330365#issuecomment-2254091442
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 330365` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- cargo-depgraph
- cargo-modules
- cargo-mutants
- insulator2

  18 packages built:

- cargo-component
- cargo-deny
- cargo-dist
- cargo-hack
- cargo-llvm-cov
- cargo-semver-checks
- cargo-tally
- cargo-tauri
- cargo-udeps
- cargo-workspaces
- cargo-zigbuild
- cinny-desktop
- kiwitalk
- modrinth-app
- modrinth-app-unwrapped
- pot
- surrealist
- treedome
