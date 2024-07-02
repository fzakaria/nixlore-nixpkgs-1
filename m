From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osinfo-db: 20240523 -> 20240701
Date: Tue, 02 Jul 2024 04:35:08 +0000
Message-ID: <323926.c2201891318@nixpkgs.nixlore.dev>
In-Reply-To: <323926@nixpkgs.nixlore.dev>
References: <323926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323926#issuecomment-2201891318
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-323926-to-release-24.05 origin/release-24.05
cd .worktree/backport-323926-to-release-24.05
git switch --create backport-323926-to-release-24.05
git cherry-pick -x ccc0cb125d7ba516846a64be32876b535bf8ae02
```
