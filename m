From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logiops: 0.3.4 -> 0.3.5
Date: Thu, 03 Oct 2024 20:06:41 +0000
Message-ID: <346065.c2392237137@nixpkgs.nixlore.dev>
In-Reply-To: <346065@nixpkgs.nixlore.dev>
References: <346065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346065#issuecomment-2392237137
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-346065-to-release-24.05 origin/release-24.05
cd .worktree/backport-346065-to-release-24.05
git switch --create backport-346065-to-release-24.05
git cherry-pick -x cdce415f9908f92f48f6b500563d99aa4fe6aded
```
