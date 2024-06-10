From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-redis-exporter: 1.60.0 -> 1.61.0
Date: Mon, 10 Jun 2024 12:50:09 +0000
Message-ID: <318671.c2158259990@nixpkgs.nixlore.dev>
In-Reply-To: <318671@nixpkgs.nixlore.dev>
References: <318671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318671#issuecomment-2158259990
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-318671-to-release-24.05 origin/release-24.05
cd .worktree/backport-318671-to-release-24.05
git switch --create backport-318671-to-release-24.05
git cherry-pick -x d01605f37ddf84df0ff1d96ef22e216c41607888
```
