From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-bench: 0.9.2 -> 0.9.3
Date: Fri, 13 Dec 2024 14:14:57 +0000
Message-ID: <364737.c2541555078@nixpkgs.nixlore.dev>
In-Reply-To: <364737@nixpkgs.nixlore.dev>
References: <364737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364737#issuecomment-2541555078
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-364737-to-release-24.11 origin/release-24.11
cd .worktree/backport-364737-to-release-24.11
git switch --create backport-364737-to-release-24.11
git cherry-pick -x 72feaf314508272d9bd656049aef55d18bd65665
```
