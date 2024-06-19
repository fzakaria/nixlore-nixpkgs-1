From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: 2.7.1 -> 2.7.3
Date: Wed, 19 Jun 2024 12:33:03 +0000
Message-ID: <308340.c2178590622@nixpkgs.nixlore.dev>
In-Reply-To: <308340@nixpkgs.nixlore.dev>
References: <308340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308340#issuecomment-2178590622
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-23.11
git worktree add -d .worktree/backport-308340-to-staging-23.11 origin/staging-23.11
cd .worktree/backport-308340-to-staging-23.11
git switch --create backport-308340-to-staging-23.11
git cherry-pick -x d3b55ee8f7106f39c7a9c2ac9ce882cf86aaa23f
```
