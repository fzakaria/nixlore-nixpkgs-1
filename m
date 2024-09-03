From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookstack: 24.05.2 -> 24.05.4
Date: Tue, 03 Sep 2024 12:08:03 +0000
Message-ID: <338990.c2326359246@nixpkgs.nixlore.dev>
In-Reply-To: <338990@nixpkgs.nixlore.dev>
References: <338990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338990#issuecomment-2326359246
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-338990-to-release-24.05 origin/release-24.05
cd .worktree/backport-338990-to-release-24.05
git switch --create backport-338990-to-release-24.05
git cherry-pick -x a8f5ef66e5d6e7f03a2c7af026d096372f651c74
```
