From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snipe-it: 7.0.11 -> 7.0.12
Date: Mon, 23 Sep 2024 12:13:47 +0000
Message-ID: <343866.c2368039901@nixpkgs.nixlore.dev>
In-Reply-To: <343866@nixpkgs.nixlore.dev>
References: <343866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343866#issuecomment-2368039901
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-343866-to-release-24.05 origin/release-24.05
cd .worktree/backport-343866-to-release-24.05
git switch --create backport-343866-to-release-24.05
git cherry-pick -x 28306a729a1e99e7f5c41772a371e865917297e0
```
