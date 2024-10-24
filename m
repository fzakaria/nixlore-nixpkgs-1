From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] difftastic: 0.60.0 -> 0.61.0
Date: Thu, 24 Oct 2024 11:14:44 +0000
Message-ID: <350907.c2434990268@nixpkgs.nixlore.dev>
In-Reply-To: <350907@nixpkgs.nixlore.dev>
References: <350907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350907#issuecomment-2434990268
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-350907-to-release-24.05 origin/release-24.05
cd .worktree/backport-350907-to-release-24.05
git switch --create backport-350907-to-release-24.05
git cherry-pick -x 1def0b659601ec52f2afb58cd0e3fdeb3996b1ee
```
