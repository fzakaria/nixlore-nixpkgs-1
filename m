From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Discord updates
Date: Fri, 28 Jun 2024 13:03:32 +0000
Message-ID: <322978.c2196857936@nixpkgs.nixlore.dev>
In-Reply-To: <322978@nixpkgs.nixlore.dev>
References: <322978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322978#issuecomment-2196857936
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-322978-to-release-23.11 origin/release-23.11
cd .worktree/backport-322978-to-release-23.11
git switch --create backport-322978-to-release-23.11
git cherry-pick -x 76551701c130bd08fb6722cdd9b95d75bd021634
```
