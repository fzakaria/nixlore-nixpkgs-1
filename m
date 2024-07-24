From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Firefox: 128.0 -> 128.0.2
Date: Wed, 24 Jul 2024 00:48:17 +0000
Message-ID: <329473.c2246648102@nixpkgs.nixlore.dev>
In-Reply-To: <329473@nixpkgs.nixlore.dev>
References: <329473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329473#issuecomment-2246648102
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-329473-to-release-24.05 origin/release-24.05
cd .worktree/backport-329473-to-release-24.05
git switch --create backport-329473-to-release-24.05
git cherry-pick -x 0e8b677bd37f09d4856be46cc95eae39ed9ba61c 5a46236992ecbb2805e5f52557cb1f755091026c
```
