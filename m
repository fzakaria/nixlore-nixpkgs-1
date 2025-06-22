From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2025-06-14 -> 2025-06-21
Date: Sun, 22 Jun 2025 09:41:05 +0000
Message-ID: <418758.c2994080075@nixpkgs.nixlore.dev>
In-Reply-To: <418758@nixpkgs.nixlore.dev>
References: <418758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418758#issuecomment-2994080075
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-418758-to-release-25.05 origin/release-25.05
cd .worktree/backport-418758-to-release-25.05
git switch --create backport-418758-to-release-25.05
git cherry-pick -x 4ad1d5e5ac29e8ff2a47709e94bd55e58d774538
```
