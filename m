From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rip2: Add shell completions
Date: Mon, 11 Nov 2024 20:33:07 +0000
Message-ID: <355234.c2468975745@nixpkgs.nixlore.dev>
In-Reply-To: <355234@nixpkgs.nixlore.dev>
References: <355234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355234#issuecomment-2468975745
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will break cross compilation (e.g. `nix build .#pkgsCross.aarch64-multiplatform.rip2`) because the generation commands can't be executed at build time.

See https://nixos.org/manual/nixpkgs/unstable/#installshellfiles-installshellcompletion-exampleusage-guarded for a way to avoid this.
