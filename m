From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-resolver: 5.7.2 -> 5.7.3
Date: Tue, 11 Jun 2024 19:06:12 +0000
Message-ID: <315880.c2161430728@nixpkgs.nixlore.dev>
In-Reply-To: <315880@nixpkgs.nixlore.dev>
References: <315880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315880#issuecomment-2161430728
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-315880-to-release-24.05 origin/release-24.05
cd .worktree/backport-315880-to-release-24.05
git switch --create backport-315880-to-release-24.05
git cherry-pick -x 5024fba1b3923e388a0304ece367fb036e3d9c63
```
