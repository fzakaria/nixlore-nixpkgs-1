From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-show-asm: 0.2.24 -> 0.2.25
Date: Sat, 06 Jan 2024 16:38:45 +0000
Message-ID: <279142.c1879750190@nixpkgs.nixlore.dev>
In-Reply-To: <279142@nixpkgs.nixlore.dev>
References: <279142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279142#issuecomment-1879750190
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-279142-to-release-23.11 origin/release-23.11
cd .worktree/backport-279142-to-release-23.11
git switch --create backport-279142-to-release-23.11
git cherry-pick -x 9121fa56b176c89065380fb78d24f16663f9c9b7
```
