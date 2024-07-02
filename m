From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `nixVersions.git`: Fix version and test it
Date: Tue, 02 Jul 2024 19:47:41 +0000
Message-ID: <323140.c2204247626@nixpkgs.nixlore.dev>
In-Reply-To: <323140@nixpkgs.nixlore.dev>
References: <323140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323140#issuecomment-2204247626
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-323140-to-release-24.05 origin/release-24.05
cd .worktree/backport-323140-to-release-24.05
git switch --create backport-323140-to-release-24.05
git cherry-pick -x 5660f47241d250b7c0bfa7759df6abca93148208 42877a5b2cb5867b5ae3c691add25c05cc69dccb
```
