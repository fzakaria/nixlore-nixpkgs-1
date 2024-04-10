From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-cherry-picks.sh maintainer script: fix handling of cherry-pick-less branches
Date: Wed, 10 Apr 2024 22:04:03 +0000
Message-ID: <303211.c2048514302@nixpkgs.nixlore.dev>
In-Reply-To: <303211@nixpkgs.nixlore.dev>
References: <303211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303211#issuecomment-2048514302
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-303211-to-release-23.11 origin/release-23.11
cd .worktree/backport-303211-to-release-23.11
git switch --create backport-303211-to-release-23.11
git cherry-pick -x b612366abc32edc61e86d0fcc0f4a08cabcf5212 dc4f2184327d7b04edda404fa8562ba5e3e17755
```
