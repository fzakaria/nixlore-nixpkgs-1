From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lauti.tests: fix the eval
Date: Thu, 29 May 2025 09:05:06 +0000
Message-ID: <411823.c2918781778@nixpkgs.nixlore.dev>
In-Reply-To: <411823@nixpkgs.nixlore.dev>
References: <411823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411823#issuecomment-2918781778
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-411823-to-release-25.05 origin/release-25.05
cd .worktree/backport-411823-to-release-25.05
git switch --create backport-411823-to-release-25.05
git cherry-pick -x 342c8ac9ec680ad50b1f2bb9b5922bd6872c72fe
```
