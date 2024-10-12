From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: update all discord packages
Date: Sat, 12 Oct 2024 17:05:54 +0000
Message-ID: <347886.c2408628684@nixpkgs.nixlore.dev>
In-Reply-To: <347886@nixpkgs.nixlore.dev>
References: <347886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347886#issuecomment-2408628684
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-347886-to-release-24.05 origin/release-24.05
cd .worktree/backport-347886-to-release-24.05
git switch --create backport-347886-to-release-24.05
git cherry-pick -x 19afd5603290706849c18ba5ad06684466c45ac9 a765e430e92e5d596ea561e807f8ebc256d8073f
```
