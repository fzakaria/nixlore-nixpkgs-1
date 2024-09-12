From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brainflow: 5.13.2 -> 5.13.3
Date: Thu, 12 Sep 2024 21:33:38 +0000
Message-ID: <341221.c2347287648@nixpkgs.nixlore.dev>
In-Reply-To: <341221@nixpkgs.nixlore.dev>
References: <341221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341221#issuecomment-2347287648
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-341221-to-release-24.05 origin/release-24.05
cd .worktree/backport-341221-to-release-24.05
git switch --create backport-341221-to-release-24.05
git cherry-pick -x dbd0ce7a178824cd3709409111b247473e9c6122
```
