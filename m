From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_zen: 6.10.7-zen1 -> 6.10.9-zen1; linuxKernel.kernels.linux_lqx: 6.10.6-lqx1 -> 6.10.9-lqx1
Date: Thu, 12 Sep 2024 07:05:00 +0000
Message-ID: <341136.c2345433203@nixpkgs.nixlore.dev>
In-Reply-To: <341136@nixpkgs.nixlore.dev>
References: <341136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341136#issuecomment-2345433203
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-341136-to-release-24.05 origin/release-24.05
cd .worktree/backport-341136-to-release-24.05
git switch --create backport-341136-to-release-24.05
git cherry-pick -x 160e68227e20f07de71f341454e42f2076ea1190
```
