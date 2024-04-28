From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/knot: use a more precise type for .settings
Date: Sun, 28 Apr 2024 13:02:24 +0000
Message-ID: <307440.c2081478276@nixpkgs.nixlore.dev>
In-Reply-To: <307440@nixpkgs.nixlore.dev>
References: <307440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307440#issuecomment-2081478276
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-307440-to-release-23.11 origin/release-23.11
cd .worktree/backport-307440-to-release-23.11
git switch --create backport-307440-to-release-23.11
git cherry-pick -x 5cb7aa5ec9f97ccc7fd4287b7dd526e783d8358d
```
