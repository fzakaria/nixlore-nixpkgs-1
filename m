From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nifi: 1.27.0 -> 1.28.0
Date: Wed, 30 Oct 2024 21:37:49 +0000
Message-ID: <351981.c2448465571@nixpkgs.nixlore.dev>
In-Reply-To: <351981@nixpkgs.nixlore.dev>
References: <351981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351981#issuecomment-2448465571
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-351981-to-release-24.05 origin/release-24.05
cd .worktree/backport-351981-to-release-24.05
git switch --create backport-351981-to-release-24.05
git cherry-pick -x d7bf46fed1417df9ce9e1d86deb4e3af35d1ff3d
```
