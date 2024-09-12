From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buffer: 0.9.2 -> 0.9.5
Date: Thu, 12 Sep 2024 13:48:40 +0000
Message-ID: <341234.c2346342980@nixpkgs.nixlore.dev>
In-Reply-To: <341234@nixpkgs.nixlore.dev>
References: <341234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341234#issuecomment-2346342980
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-341234-to-release-24.05 origin/release-24.05
cd .worktree/backport-341234-to-release-24.05
git switch --create backport-341234-to-release-24.05
git cherry-pick -x 1c880b7b3ae848f10dbbf1ee07d6707ed3613668
```
