From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop-beta: drop
Date: Fri, 22 Nov 2024 16:45:20 +0000
Message-ID: <357587.c2494226527@nixpkgs.nixlore.dev>
In-Reply-To: <357587@nixpkgs.nixlore.dev>
References: <357587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357587#issuecomment-2494226527
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-357587-to-release-24.11 origin/release-24.11
cd .worktree/backport-357587-to-release-24.11
git switch --create backport-357587-to-release-24.11
git cherry-pick -x f8c5ffa59f340ae03b339e6db75262cd859edc9d
```
