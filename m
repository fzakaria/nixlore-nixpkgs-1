From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] b4: 0.12.4 -> 0.13.0
Date: Sat, 17 Feb 2024 13:47:54 +0000
Message-ID: <289303.c1950201731@nixpkgs.nixlore.dev>
In-Reply-To: <289303@nixpkgs.nixlore.dev>
References: <289303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289303#issuecomment-1950201731
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-289303-to-release-23.11 origin/release-23.11
cd .worktree/backport-289303-to-release-23.11
git switch --create backport-289303-to-release-23.11
git cherry-pick -x 18845edbcb8cceff9caf19be454b00a8faacdbcf
```
