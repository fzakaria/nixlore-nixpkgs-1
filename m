From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simdjson: 3.9.5 -> 3.10.0
Date: Sat, 03 Aug 2024 09:03:15 +0000
Message-ID: <331646.c2266646812@nixpkgs.nixlore.dev>
In-Reply-To: <331646@nixpkgs.nixlore.dev>
References: <331646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331646#issuecomment-2266646812
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 331646` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python311Packages.conda
- python311Packages.conda.dist
- python312Packages.conda
- python312Packages.conda.dist

  10 packages built:

- libmamba
- python311Packages.conda-libmamba-solver
- python311Packages.conda-libmamba-solver.dist
- python311Packages.libmambapy
- python311Packages.libmambapy.dist
- python312Packages.conda-libmamba-solver
- python312Packages.conda-libmamba-solver.dist
- python312Packages.libmambapy
- python312Packages.libmambapy.dist
- simdjson
