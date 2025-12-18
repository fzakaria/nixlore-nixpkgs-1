From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealdb: 2.3.2 -> 2.3.3
Date: Thu, 18 Dec 2025 15:33:46 +0000
Message-ID: <411952.c3670874820@nixpkgs.nixlore.dev>
In-Reply-To: <411952@nixpkgs.nixlore.dev>
References: <411952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411952#issuecomment-3670874820
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-411952-to-release-25.05 origin/release-25.05
cd .worktree/backport-411952-to-release-25.05
git switch --create backport-411952-to-release-25.05
git cherry-pick -x ceda087e2196cdf518a467e3e2aeda4d2b9641c4
```
