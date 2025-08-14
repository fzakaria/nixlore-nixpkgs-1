From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: 1.26.0 -> 1.26.3
Date: Thu, 14 Aug 2025 19:39:51 +0000
Message-ID: <420649.c3189666814@nixpkgs.nixlore.dev>
In-Reply-To: <420649@nixpkgs.nixlore.dev>
References: <420649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420649#issuecomment-3189666814
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-420649-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-420649-to-staging-25.05
git switch --create backport-420649-to-staging-25.05
git cherry-pick -x d1964e1780138fb4dc2032bf7010a271b7bb32a9
```
