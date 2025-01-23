From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-sdk: set dontCheckForBrokenSymlinks
Date: Thu, 23 Jan 2025 19:32:25 +0000
Message-ID: <376043.c2610849374@nixpkgs.nixlore.dev>
In-Reply-To: <376043@nixpkgs.nixlore.dev>
References: <376043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376043#issuecomment-2610849374
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `stdenv` still won't build for aarch64-darwin.
> 
> ```
> ERROR: noBrokenSymlinks: the symlink /nix/store/65411519w4c992fffnw9pj3agd4p3l75-clang-wrapper-19.1.6/resource-root/share points to a missing target /nix/store/w5hmg9ygb7qg64cy0sygaj1k0np9fi47-compiler-rt-19.1.6/share
> ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
> ```

That failure is tracked by #376202.
