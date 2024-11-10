From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buck2: Add shell completions
Date: Sun, 10 Nov 2024 10:25:23 +0000
Message-ID: <354758.c2466676442@nixpkgs.nixlore.dev>
In-Reply-To: <354758@nixpkgs.nixlore.dev>
References: <354758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354758#issuecomment-2466676442
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will break cross compilation (e.g. `nix build .#pkgsCross.aarch64-multiplatform.buck2) because the generation commands can't be executed at build time.

See https://nixos.org/manual/nixpkgs/unstable/#installshellfiles-installshellcompletion-exampleusage-guarded for a way to avoid this.
