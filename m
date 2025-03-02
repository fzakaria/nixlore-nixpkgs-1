From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: 2.11.31 -> 2.11.32
Date: Sun, 02 Mar 2025 13:48:42 +0000
Message-ID: <386122.c2692742315@nixpkgs.nixlore.dev>
In-Reply-To: <386122@nixpkgs.nixlore.dev>
References: <386122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386122#issuecomment-2692742315
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-386122-to-release-24.11 origin/release-24.11
cd .worktree/backport-386122-to-release-24.11
git switch --create backport-386122-to-release-24.11
git cherry-pick -x 2d3bad249c1446a4f95d37aee9768209a96670a6
```
