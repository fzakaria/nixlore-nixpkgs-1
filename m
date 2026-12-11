From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: remap Darwin libpython debug paths to reduce closure size
Date: Fri, 11 Dec 2026 13:43:08 +0000
Message-ID: <599884.c7622367162@nixpkgs.nixlore.dev>
In-Reply-To: <599884@nixpkgs.nixlore.dev>
References: <599884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599884#issuecomment-7622367162
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On #macos:nixos.org matrix channel there was a suggestion to use something similar to https://github.com/NixOS/nixpkgs/blob/fbe7332cde207d806652490ed91c6fc55674e0d0/pkgs/development/compilers/swift/by-name/st/stdlib/package.nix#L84_L93

If no reviews I plan to merge this first and then try/experiment with that suggested approach and if it works open a second PR to move towards that. (So that if that takes more time to adapt/review at least during the next staging-next cycle the python3 closure is reduced)
