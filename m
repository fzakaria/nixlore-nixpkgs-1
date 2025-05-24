From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/rl2505: move variants to 25.05
Date: Sat, 24 May 2025 13:37:20 +0000
Message-ID: <410359.c2906837262@nixpkgs.nixlore.dev>
In-Reply-To: <410359@nixpkgs.nixlore.dev>
References: <410359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410359#issuecomment-2906837262
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-410359-to-release-25.05 origin/release-25.05
cd .worktree/backport-410359-to-release-25.05
git switch --create backport-410359-to-release-25.05
git cherry-pick -x bb23492d23460e00c4aff751d51ba04d2397da36
```
