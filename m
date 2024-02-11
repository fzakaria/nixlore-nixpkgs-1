From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2_1_6: 1.6.4 -> 1.6.5
Date: Sun, 11 Feb 2024 14:22:43 +0000
Message-ID: <287841.r1874378511@nixpkgs.nixlore.dev>
In-Reply-To: <287841@nixpkgs.nixlore.dev>
References: <287841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287841#pullrequestreview-1874378511
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, I made some tests with Biome without any problems.

https://github.com/libgit2/libgit2/releases/tag/v1.6.5

Result of `nixpkgs-review pr 287841` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built:

- biome
- cargo-generate
- cargo-workspaces
- libgit2_1_6
- libgit2_1_6.dev
- libgit2_1_6.lib
- nix-init

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
