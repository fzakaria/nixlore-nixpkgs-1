From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: 3.9.8 -> 3.9.9
Date: Wed, 16 Oct 2024 17:25:39 +0000
Message-ID: <348864.c2417461887@nixpkgs.nixlore.dev>
In-Reply-To: <348864@nixpkgs.nixlore.dev>
References: <348864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348864#issuecomment-2417461887
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-348864-to-release-24.05 origin/release-24.05
cd .worktree/backport-348864-to-release-24.05
git switch --create backport-348864-to-release-24.05
git cherry-pick -x 8c5a555e338b5a30704c45de55e016eabf9c55c7
```
