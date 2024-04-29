From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-bloat: 0.11.1 -> 0.12.0
Date: Mon, 29 Apr 2024 07:06:00 +0000
Message-ID: <307652.c2082021480@nixpkgs.nixlore.dev>
In-Reply-To: <307652@nixpkgs.nixlore.dev>
References: <307652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307652#issuecomment-2082021480
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-307652-to-release-23.11 origin/release-23.11
cd .worktree/backport-307652-to-release-23.11
git switch --create backport-307652-to-release-23.11
git cherry-pick -x a6639281460e5cab3823ec6edee6471edf90c25e
```
