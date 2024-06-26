From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icu: Make static linking possible
Date: Wed, 26 Jun 2024 13:06:53 +0000
Message-ID: <304772.c2191648400@nixpkgs.nixlore.dev>
In-Reply-To: <304772@nixpkgs.nixlore.dev>
References: <304772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304772#issuecomment-2191648400
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.05
git worktree add -d .worktree/backport-304772-to-staging-24.05 origin/staging-24.05
cd .worktree/backport-304772-to-staging-24.05
git switch --create backport-304772-to-staging-24.05
git cherry-pick -x f3dee8a2e201ee0672d4268a062c3ec6f8f855c4
```
