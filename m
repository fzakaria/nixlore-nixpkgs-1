From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] GNOME updates 2025-01-08
Date: Fri, 10 Jan 2025 22:43:34 +0000
Message-ID: <372080.c2584615077@nixpkgs.nixlore.dev>
In-Reply-To: <372080@nixpkgs.nixlore.dev>
References: <372080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372080#issuecomment-2584615077
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-372080-to-release-24.11 origin/release-24.11
cd .worktree/backport-372080-to-release-24.11
git switch --create backport-372080-to-release-24.11
git cherry-pick -x ea87e62e90b76a84a6b41a09cca3080a31f4a483 a530fa938fab2fc91ea68c5b30ce5b4df798ac9e 0ab035b277d994bd8109496a1b8f9a9f4dc97609 b5eafb52952841ea2bac08312dac3b10464dea34 febf42c76d7500bebcca5f624d104f0575f53e12 5aff3b0a890288e24f19c53ac8abecdda3c161d8 784a71bab5f85cb7d66693f26879c3f38991e1e5 ef6d8cb6bd764c285226b6cb730c80881423baeb a208e10f0ac2a221cc1e085b7f7de4bdbe4e5db2
```
