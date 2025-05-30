From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awsebcli: 3.24 -> 3.24.1
Date: Fri, 30 May 2025 20:33:40 +0000
Message-ID: <412207.c2923425696@nixpkgs.nixlore.dev>
In-Reply-To: <412207@nixpkgs.nixlore.dev>
References: <412207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412207#issuecomment-2923425696
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-412207-to-release-25.05 origin/release-25.05
cd .worktree/backport-412207-to-release-25.05
git switch --create backport-412207-to-release-25.05
git cherry-pick -x 9c0e393b2671598b09adea325ba828b3592146b7
```
