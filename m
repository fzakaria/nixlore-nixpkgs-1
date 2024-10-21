From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio: 1.1.110 -> 2.0.7
Date: Mon, 21 Oct 2024 22:15:53 +0000
Message-ID: <350214.c2427840535@nixpkgs.nixlore.dev>
In-Reply-To: <350214@nixpkgs.nixlore.dev>
References: <350214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350214#issuecomment-2427840535
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-350214-to-release-24.05 origin/release-24.05
cd .worktree/backport-350214-to-release-24.05
git switch --create backport-350214-to-release-24.05
git cherry-pick -x 56444f5f6a71400d7e34ca983ff7af0ef2765e4a 5579fe359c6969b6587d68a66f2c42dab46d5f20
```
