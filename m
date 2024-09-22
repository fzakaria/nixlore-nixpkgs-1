From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird: 0.29.3 -> 0.29.4
Date: Sun, 22 Sep 2024 11:11:24 +0000
Message-ID: <343270.c2366730022@nixpkgs.nixlore.dev>
In-Reply-To: <343270@nixpkgs.nixlore.dev>
References: <343270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343270#issuecomment-2366730022
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-343270-to-release-24.05 origin/release-24.05
cd .worktree/backport-343270-to-release-24.05
git switch --create backport-343270-to-release-24.05
git cherry-pick -x 9098c0ad9fc427be0ffc6787628c1c0941c17c40
```
