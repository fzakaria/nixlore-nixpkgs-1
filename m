From: "MoritzR" <MoritzR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: fints2ledger
Date: Fri, 28 Nov 2025 22:03:41 +0000
Message-ID: <370759.c3590610006@nixpkgs.nixlore.dev>
In-Reply-To: <370759@nixpkgs.nixlore.dev>
References: <370759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370759#issuecomment-3590610006
X-GitHub-Login: MoritzR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@devurandom I just stumbled upon this by accident.
I have a flake.nix in the repository for some month now.
Not sure if this tool is big enough to be in nixpkgs, you can use the flake though.

You can install it via `nix profile install github:MoritzR/fints2ledger`.
I personally have added ` {home.packages = [inputs.fints2ledger.packages.${linux.system}.default];}` as a home-manager module for my systems.
