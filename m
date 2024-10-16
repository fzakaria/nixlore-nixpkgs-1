From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edl: mark as unfree
Date: Wed, 16 Oct 2024 00:24:02 +0000
Message-ID: <348934.c2415388158@nixpkgs.nixlore.dev>
In-Reply-To: <348934@nixpkgs.nixlore.dev>
References: <348934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348934#issuecomment-2415388158
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-348934-to-release-24.05 origin/release-24.05
cd .worktree/backport-348934-to-release-24.05
git switch --create backport-348934-to-release-24.05
git cherry-pick -x 978f4e458ff492d035bab86a0bee5501bc1c8ac3
```
