From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplex-chat-desktop: 5.4.4 -> 5.5.5
Date: Fri, 23 Feb 2024 21:49:30 +0000
Message-ID: <290894.c1962047089@nixpkgs.nixlore.dev>
In-Reply-To: <290894@nixpkgs.nixlore.dev>
References: <290894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290894#issuecomment-1962047089
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-290894-to-release-23.11 origin/release-23.11
cd .worktree/backport-290894-to-release-23.11
git switch --create backport-290894-to-release-23.11
git cherry-pick -x 2757a8c37714db26045e62ee6662caac691cd68f
```
