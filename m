From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 1.4.0 -> 1.4.1
Date: Wed, 10 Jul 2024 20:10:01 +0000
Message-ID: <316178.c2221345369@nixpkgs.nixlore.dev>
In-Reply-To: <316178@nixpkgs.nixlore.dev>
References: <316178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316178#issuecomment-2221345369
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.05
git worktree add -d .worktree/backport-316178-to-staging-24.05 origin/staging-24.05
cd .worktree/backport-316178-to-staging-24.05
git switch --create backport-316178-to-staging-24.05
git cherry-pick -x 9d76da314b9262ae22086f859f4a815e7b33a54d
```
