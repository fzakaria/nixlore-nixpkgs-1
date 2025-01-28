From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.scrap-engine: 1.4.1 -> 1.4.2
Date: Tue, 28 Jan 2025 16:00:15 +0000
Message-ID: <377527.c2619414440@nixpkgs.nixlore.dev>
In-Reply-To: <377527@nixpkgs.nixlore.dev>
References: <377527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377527#issuecomment-2619414440
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-377527-to-release-24.11 origin/release-24.11
cd .worktree/backport-377527-to-release-24.11
git switch --create backport-377527-to-release-24.11
git cherry-pick -x 2a93bd11d9a318b9e6fd618e57081cc03c4d6043
```
