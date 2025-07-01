From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ase: fix build
Date: Tue, 01 Jul 2025 15:35:45 +0000
Message-ID: <420916.c3024548958@nixpkgs.nixlore.dev>
In-Reply-To: <420916@nixpkgs.nixlore.dev>
References: <420916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420916#issuecomment-3024548958
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gpaw` failure on Darwin:
`ld: unknown option: -rpath=/nix/store/hyrnwk5m63jld5nk082mpas4xkcwr8yl-libxc-6.2.2//lib
clang: error: linker command failed with exit code 1 (use -v to see invocation)`

@sheepforce I've been seeing this linker error pop up in multiple places recently. I don't think it's specific to this PR.
