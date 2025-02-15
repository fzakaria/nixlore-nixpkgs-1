From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc: 1.10.1 -> 1.10.2
Date: Sat, 15 Feb 2025 13:26:43 +0000
Message-ID: <382277.c2660925815@nixpkgs.nixlore.dev>
In-Reply-To: <382277@nixpkgs.nixlore.dev>
References: <382277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382277#issuecomment-2660925815
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-382277-to-release-24.11 origin/release-24.11
cd .worktree/backport-382277-to-release-24.11
git switch --create backport-382277-to-release-24.11
git cherry-pick -x 543745ab7e8840747f6e4db20f1dd758d43fc425
```
