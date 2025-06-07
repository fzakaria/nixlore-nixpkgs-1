From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] flake-checker: 0.2.6 -> 0.2.7
Date: Sat, 07 Jun 2025 17:50:18 +0000
Message-ID: <414798.r2907639074@nixpkgs.nixlore.dev>
In-Reply-To: <414798@nixpkgs.nixlore.dev>
References: <414798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414798#pullrequestreview-2907639074
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I looked through [the release notes for this version of flake-checker](https://github.com/DeterminateSystems/flake-checker/releases/tag/v0.2.7), and it looks like there isn’t any breaking changes so I think that this pull request is acceptable for backporting.

I tested this pull request out on NixOS 25.05, and everything seemed to work fine. `flake-checker` succeeded when I expected it to, and it gave errors when I expected it to.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 414798`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- flake-checker

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
