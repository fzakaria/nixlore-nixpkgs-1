From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeradius: 3.2.4 -> 3.2.5
Date: Mon, 15 Jul 2024 15:11:08 +0000
Message-ID: <325997.c2228737472@nixpkgs.nixlore.dev>
In-Reply-To: <325997@nixpkgs.nixlore.dev>
References: <325997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325997#issuecomment-2228737472
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-325997-to-release-24.05 origin/release-24.05
cd .worktree/backport-325997-to-release-24.05
git switch --create backport-325997-to-release-24.05
git cherry-pick -x 63c623c3ffc67db74de65a8ccc23a559b05126c9
```
