From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: 1.8.0 -> 1.8.1
Date: Wed, 02 Jul 2025 00:30:19 +0000
Message-ID: <421497.c3025926232@nixpkgs.nixlore.dev>
In-Reply-To: <421497@nixpkgs.nixlore.dev>
References: <421497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421497#issuecomment-3025926232
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-421497-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-421497-to-staging-25.05
git switch --create backport-421497-to-staging-25.05
git cherry-pick -x 0ad0253c091fc1b8bd9acbc72bcf45c14cf7d0f5
```
