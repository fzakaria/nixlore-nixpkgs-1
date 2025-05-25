From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ida-free: switch to requireFile
Date: Sun, 25 May 2025 16:44:21 +0000
Message-ID: <410795.c2907936662@nixpkgs.nixlore.dev>
In-Reply-To: <410795@nixpkgs.nixlore.dev>
References: <410795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410795#issuecomment-2907936662
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-410795-to-release-24.11 origin/release-24.11
cd .worktree/backport-410795-to-release-24.11
git switch --create backport-410795-to-release-24.11
git cherry-pick -x 00ca994bbb35f4bfa6a7c6ec63a1cc68434e76db 274bdab79f2e325d7500eb6a4e2f3930d73c2f35
```
