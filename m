From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xivlauncher: 1.0.9 -> 1.1.0
Date: Mon, 01 Jul 2024 22:07:39 +0000
Message-ID: <323269.c2201161040@nixpkgs.nixlore.dev>
In-Reply-To: <323269@nixpkgs.nixlore.dev>
References: <323269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323269#issuecomment-2201161040
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-323269-to-release-24.05 origin/release-24.05
cd .worktree/backport-323269-to-release-24.05
git switch --create backport-323269-to-release-24.05
git cherry-pick -x 6acd31ddaff676c571d58636985a4802f7743809
```
