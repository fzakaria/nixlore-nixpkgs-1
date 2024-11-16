From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ad: 0.1.3 -> 0.2.0
Date: Sat, 16 Nov 2024 14:57:55 +0000
Message-ID: <356324.c2480604750@nixpkgs.nixlore.dev>
In-Reply-To: <356324@nixpkgs.nixlore.dev>
References: <356324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356324#issuecomment-2480604750
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-356324-to-release-24.11 origin/release-24.11
cd .worktree/backport-356324-to-release-24.11
git switch --create backport-356324-to-release-24.11
git cherry-pick -x eb0346f33286e8230aef563f99b3bc74ba21f9a5
```
