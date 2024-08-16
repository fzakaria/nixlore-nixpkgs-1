From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deconz: 2.27.6 -> 2.28.0
Date: Fri, 16 Aug 2024 17:09:41 +0000
Message-ID: <335068.c2293862310@nixpkgs.nixlore.dev>
In-Reply-To: <335068@nixpkgs.nixlore.dev>
References: <335068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335068#issuecomment-2293862310
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-335068-to-release-24.05 origin/release-24.05
cd .worktree/backport-335068-to-release-24.05
git switch --create backport-335068-to-release-24.05
git cherry-pick -x 6f8ad7e4d0bcb4e93aced92ebe7a9b45a8150a26
```
