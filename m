From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fava: 1.26.3 -> 1.26.4
Date: Sun, 31 Dec 2023 16:19:29 +0000
Message-ID: <277873.c1872986889@nixpkgs.nixlore.dev>
In-Reply-To: <277873@nixpkgs.nixlore.dev>
References: <277873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277873#issuecomment-1872986889
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-277873-to-release-23.11 origin/release-23.11
cd .worktree/backport-277873-to-release-23.11
git switch --create backport-277873-to-release-23.11
git cherry-pick -x 2e382a29eb84ddf5c2661bf05ae737ed2bbfe5f6
```
