From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloat: unstable-2023-12-28 -> unstable-2024-02-12
Date: Thu, 15 Feb 2024 09:42:15 +0000
Message-ID: <288839.c1945709952@nixpkgs.nixlore.dev>
In-Reply-To: <288839@nixpkgs.nixlore.dev>
References: <288839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288839#issuecomment-1945709952
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-288839-to-release-23.11 origin/release-23.11
cd .worktree/backport-288839-to-release-23.11
git switch --create backport-288839-to-release-23.11
git cherry-pick -x 3709c7853d9973230bd6057deab50f5865c00d9c
```
