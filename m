From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: 14.0.2 -> 14.0.3
Date: Wed, 29 Nov 2023 22:01:47 +0000
Message-ID: <270926.c1832770848@nixpkgs.nixlore.dev>
In-Reply-To: <270926@nixpkgs.nixlore.dev>
References: <270926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270926#issuecomment-1832770848
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-270926-to-release-23.11 origin/release-23.11
cd .worktree/backport-270926-to-release-23.11
git switch --create backport-270926-to-release-23.11
git cherry-pick -x 0f91ab85e61a9be95dd2175707550f3f92612160
```
