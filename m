From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: Update pinned Nixpkgs
Date: Tue, 10 Dec 2024 17:59:37 +0000
Message-ID: <361165.c2532472891@nixpkgs.nixlore.dev>
In-Reply-To: <361165@nixpkgs.nixlore.dev>
References: <361165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361165#issuecomment-2532472891
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-361165-to-release-24.11 origin/release-24.11
cd .worktree/backport-361165-to-release-24.11
git switch --create backport-361165-to-release-24.11
git cherry-pick -x c9bbb9962cf7b979c26c86e99663a632feb0883e
```
