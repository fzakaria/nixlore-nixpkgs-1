From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stl-thumb: init at 0.5.0
Date: Sat, 04 Jan 2025 21:49:04 +0000
Message-ID: <370942.r2530794993@nixpkgs.nixlore.dev>
In-Reply-To: <370942@nixpkgs.nixlore.dev>
References: <370942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370942#pullrequestreview-2530794993
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. For consistency with other packages, consider running `nix-shell -p nixpkgs-hammering --run "nixpkgs-hammer stl-thumb"` in the root Nixpkgs directory, and make the edits the program tells you to.

2. Please review the [Commit Conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) and squash your commits appropriately. There should be two commits total:
    1. `maintainers: add SyntaxualSugar`
    2. `stl-thumb: init at 0.5.0`
