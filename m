From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron_32: 32.1.2 -> 32.2.1, electron_33-bin: init at 33.0.0
Date: Mon, 21 Oct 2024 21:25:22 +0000
Message-ID: <350122.c2427749528@nixpkgs.nixlore.dev>
In-Reply-To: <350122@nixpkgs.nixlore.dev>
References: <350122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350122#issuecomment-2427749528
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-350122-to-release-24.05 origin/release-24.05
cd .worktree/backport-350122-to-release-24.05
git switch --create backport-350122-to-release-24.05
git cherry-pick -x d5262c269ee23bd70d7ef61ab43bc9eda0d80bef 34c5e9c983b61b8ccaf54f7ce11c5885a84cf61a 1463bbcc8c5195b7305b991da8f13fa018f68002 b01aa67a3855198ec983ec0ec5951abef4489abb 6900650847809fe479d6f4518fb83b1072e92878
```
