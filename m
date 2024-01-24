From: "tr3foil" <tr3foil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-contrib: unstable-2023-06-30 -> 0-unstable-2024-01-20
Date: Wed, 24 Jan 2024 21:46:28 +0000
Message-ID: <283388.c1908968161@nixpkgs.nixlore.dev>
In-Reply-To: <283388@nixpkgs.nixlore.dev>
References: <283388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283388#issuecomment-1908968161
X-GitHub-Login: tr3foil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should I move the package to `pkgs/by-name/`? The [manual migration guidlines](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#manual-migration-guidelines) say it should be lightly encouraged while the code is being worked on anyway.

In [`all-packages.nix`](https://github.com/NixOS/nixpkgs/blob/75c29d4ecea2234955183f0d7e843c629fd01459/pkgs/top-level/all-packages.nix#L32597) the package is called with `recurseIntoAtttrs (callPackages ../applications/misc/sway-contrib)`, so it looks like the entry will have to stay even if we moved the package to by-name.
