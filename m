From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: 2024.5.2 -> 2024.5.3
Date: Sat, 25 May 2024 12:59:45 +0000
Message-ID: <314370.c2131246493@nixpkgs.nixlore.dev>
In-Reply-To: <314370@nixpkgs.nixlore.dev>
References: <314370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314370#issuecomment-2131246493
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-314370-to-release-24.05 origin/release-24.05
cd .worktree/backport-314370-to-release-24.05
git switch --create backport-314370-to-release-24.05
git cherry-pick -x 24decc1ea8f437eaf15453beeb9b897533d0ec95
```
