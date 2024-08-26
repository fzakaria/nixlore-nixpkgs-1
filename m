From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i2p: 2.6.0 -> 2.6.1
Date: Mon, 26 Aug 2024 03:40:59 +0000
Message-ID: <337305.c2309243661@nixpkgs.nixlore.dev>
In-Reply-To: <337305@nixpkgs.nixlore.dev>
References: <337305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337305#issuecomment-2309243661
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-337305-to-release-24.05 origin/release-24.05
cd .worktree/backport-337305-to-release-24.05
git switch --create backport-337305-to-release-24.05
git cherry-pick -x 6f479830a2611b68672aba475779c9832eb09dc7
```
