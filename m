From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Treewide Nix reformat pass 1 [skip treewide]
Date: Fri, 12 Jul 2024 00:26:34 +0000
Message-ID: <322537.c2224189048@nixpkgs.nixlore.dev>
In-Reply-To: <322537@nixpkgs.nixlore.dev>
References: <322537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322537#issuecomment-2224189048
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make this PR easier to review, I split off the enforcement for new files into https://github.com/NixOS/nixpkgs/pull/326407. So this PR is only for the treewide format now! Also note:
- I added instructions to the [PR description](https://github.com/NixOS/nixpkgs/pull/322537#issue-2373969216) on how the entire contents of this PR can be reproduced, allowing anybody to easily check it
- Some nixfmt fixes should be merged and propagated before this is merged, see the PR description
