From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluffychat: don't hardcode path in .desktop file
Date: Sat, 20 Jan 2024 16:53:24 +0000
Message-ID: <280533.c1902174071@nixpkgs.nixlore.dev>
In-Reply-To: <280533@nixpkgs.nixlore.dev>
References: <280533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280533#issuecomment-1902174071
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-280533-to-release-23.11 origin/release-23.11
cd .worktree/backport-280533-to-release-23.11
git switch --create backport-280533-to-release-23.11
git cherry-pick -x 1c8d21c2d69eac01d14ae0d09ea9c74e4ae2f3d3 799702f2e704f2ee68b4334cb3d2d246f1aebd5f
```
