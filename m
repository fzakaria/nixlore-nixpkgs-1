From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: 124.0.2478.67 -> 124.0.2478.80
Date: Thu, 09 May 2024 19:31:16 +0000
Message-ID: <309246.c2103288557@nixpkgs.nixlore.dev>
In-Reply-To: <309246@nixpkgs.nixlore.dev>
References: <309246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309246#issuecomment-2103288557
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-309246-to-release-23.11 origin/release-23.11
cd .worktree/backport-309246-to-release-23.11
git switch --create backport-309246-to-release-23.11
git cherry-pick -x ef3ee8602ed4d47caead727855c7e2e5e6d474f8
```
