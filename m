From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubescape: 3.0.22 -> 3.0.23
Date: Fri, 10 Jan 2025 11:00:00 +0000
Message-ID: <372539.c2582429856@nixpkgs.nixlore.dev>
In-Reply-To: <372539@nixpkgs.nixlore.dev>
References: <372539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372539#issuecomment-2582429856
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-372539-to-release-24.11 origin/release-24.11
cd .worktree/backport-372539-to-release-24.11
git switch --create backport-372539-to-release-24.11
git cherry-pick -x 6d10d8adf8453a59c220d9c65fed6ea4a4956911
```
