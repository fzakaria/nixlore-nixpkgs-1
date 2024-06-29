From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd.libcMinimal: Cut down on deps, don't build tags
Date: Sat, 29 Jun 2024 17:36:52 +0000
Message-ID: <323402.c2198271655@nixpkgs.nixlore.dev>
In-Reply-To: <323402@nixpkgs.nixlore.dev>
References: <323402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323402#issuecomment-2198271655
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-323402-to-release-24.05 origin/release-24.05
cd .worktree/backport-323402-to-release-24.05
git switch --create backport-323402-to-release-24.05
git cherry-pick -x f9dbc8f83eebfa20faac1f373c5d3586e2b5378b
```
