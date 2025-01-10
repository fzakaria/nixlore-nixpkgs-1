From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefoxpwa: 2.13.1 -> 2.13.2
Date: Fri, 10 Jan 2025 07:23:37 +0000
Message-ID: <372499.c2581951433@nixpkgs.nixlore.dev>
In-Reply-To: <372499@nixpkgs.nixlore.dev>
References: <372499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372499#issuecomment-2581951433
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-372499-to-release-24.11 origin/release-24.11
cd .worktree/backport-372499-to-release-24.11
git switch --create backport-372499-to-release-24.11
git cherry-pick -x aae679589d550ad22eed2b4fc2430d4375ec8c15 35b9acd3d4c7b5beb7ac51795aaa0552b313913a
```
