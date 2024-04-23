From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] haskell.compiler.ghc*: cross-compiled ghc [iteration on alex's PR]
Date: Tue, 23 Apr 2024 03:01:59 +0000
Message-ID: <305392.c2071320526@nixpkgs.nixlore.dev>
In-Reply-To: <305392@nixpkgs.nixlore.dev>
References: <305392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305392#issuecomment-2071320526
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[I have successfully used this PR's branch to boot a native compiler and build nix-output-monitor and ShellCheck on RISC-V.](https://github.com/AlexandreTunstall/nixos-riscv/tree/df3a550f99766ae7bfe88449494648cdb5f65e53)

The GHC 9.4.8 cross-build still needs to be unregisterised, but through the rebuild I was able to obtain a fully functional native RISC-V compiler, so there has been no regression on that front.

Since a cross-compiled 9.4.8 can be used to boot a native 9.6.5, please feel free to update the cross sanity test to build 9.4.8 instead of 8.10.7.
I can't remember why my past testing led me to believe that only 8.10.7 was usable as a boot compiler, but it no longer seems to be an issue.
