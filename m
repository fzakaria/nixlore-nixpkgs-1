From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citations: 0.7.0 -> 0.8.0
Date: Thu, 27 Mar 2025 03:05:52 +0000
Message-ID: <392574.c2756388533@nixpkgs.nixlore.dev>
In-Reply-To: <392574@nixpkgs.nixlore.dev>
References: <392574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392574#issuecomment-2756388533
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-392574-to-release-24.11 origin/release-24.11
cd .worktree/backport-392574-to-release-24.11
git switch --create backport-392574-to-release-24.11
git cherry-pick -x 8860f159672eca8c5dddabb2d368b495e7fae8d1
```
