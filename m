From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earthly: 0.8.14 -> 0.8.15
Date: Tue, 16 Jul 2024 11:57:11 +0000
Message-ID: <326733.c2230708299@nixpkgs.nixlore.dev>
In-Reply-To: <326733@nixpkgs.nixlore.dev>
References: <326733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326733#issuecomment-2230708299
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-326733-to-release-24.05 origin/release-24.05
cd .worktree/backport-326733-to-release-24.05
git switch --create backport-326733-to-release-24.05
git cherry-pick -x e390a2413116022e492bbc15ddc6899dd95be693
```
