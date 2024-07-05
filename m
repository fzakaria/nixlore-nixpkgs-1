From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove jonringer as package maintainer and code owner
Date: Fri, 05 Jul 2024 18:39:04 +0000
Message-ID: <322386.c2211275039@nixpkgs.nixlore.dev>
In-Reply-To: <322386@nixpkgs.nixlore.dev>
References: <322386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322386#issuecomment-2211275039
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-322386-to-release-24.05 origin/release-24.05
cd .worktree/backport-322386-to-release-24.05
git switch --create backport-322386-to-release-24.05
git cherry-pick -x 56661d09f2b251029eb00b3096e06ad286261354 6f73c1a2ba445b6eac07514e4c64b6583d3da37b fbe8538aa1c339d30082008a2bc634d00730cf0d 0d67d7131f8c7d8b09a54961e29a14dfa1012339 7c2203aa29e7fb3bcead643673db3209bfdd4936
```
