From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss_latest: 3.95 -> 3.96
Date: Sat, 16 Dec 2023 13:40:28 +0000
Message-ID: <274588.c1858821404@nixpkgs.nixlore.dev>
In-Reply-To: <274588@nixpkgs.nixlore.dev>
References: <274588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274588#issuecomment-1858821404
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-274588-to-release-23.05 origin/release-23.05
cd .worktree/backport-274588-to-release-23.05
git switch --create backport-274588-to-release-23.05
git cherry-pick -x 2d7244530d119cbe2478ca152426c2d3072b13a0
```
