From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeal: fix build against Qt 6.7.2
Date: Tue, 20 Aug 2024 19:22:14 +0000
Message-ID: <335763.c2299597096@nixpkgs.nixlore.dev>
In-Reply-To: <335763@nixpkgs.nixlore.dev>
References: <335763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335763#issuecomment-2299597096
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-335763-to-release-24.05 origin/release-24.05
cd .worktree/backport-335763-to-release-24.05
git switch --create backport-335763-to-release-24.05
git cherry-pick -x 66c27851b83f1bfa553f003324722d0ede0b8127
```
