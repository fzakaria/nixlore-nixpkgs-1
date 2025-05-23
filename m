From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-transition-table: fix build failure
Date: Fri, 23 May 2025 09:20:49 +0000
Message-ID: <369369.c2903822813@nixpkgs.nixlore.dev>
In-Reply-To: <369369@nixpkgs.nixlore.dev>
References: <369369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369369#issuecomment-2903822813
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-369369-to-release-25.05 origin/release-25.05
cd .worktree/backport-369369-to-release-25.05
git switch --create backport-369369-to-release-25.05
git cherry-pick -x a50278845b4b44f89ff437801eb67dd53720f964
```
