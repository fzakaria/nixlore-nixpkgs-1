From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gallery-dl: 1.27.1 -> 1.27.2
Date: Mon, 05 Aug 2024 08:39:40 +0000
Message-ID: <332055.c2268496771@nixpkgs.nixlore.dev>
In-Reply-To: <332055@nixpkgs.nixlore.dev>
References: <332055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332055#issuecomment-2268496771
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-332055-to-release-24.05 origin/release-24.05
cd .worktree/backport-332055-to-release-24.05
git switch --create backport-332055-to-release-24.05
git cherry-pick -x e06e1bda5d7cf2f48b66e8771fa2c9622f1ad8d1
```
