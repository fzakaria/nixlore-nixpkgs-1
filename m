From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergerfs: 2.40.0 -> 2.40.1
Date: Tue, 27 Feb 2024 13:48:24 +0000
Message-ID: <291634.c1966590393@nixpkgs.nixlore.dev>
In-Reply-To: <291634@nixpkgs.nixlore.dev>
References: <291634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291634#issuecomment-1966590393
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-291634-to-release-23.11 origin/release-23.11
cd .worktree/backport-291634-to-release-23.11
git switch --create backport-291634-to-release-23.11
git cherry-pick -x d69d4b742e0ea3c70d844e3587cce074fa2c497a
```
