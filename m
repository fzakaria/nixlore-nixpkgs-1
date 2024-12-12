From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-kcp: 0.26.0 -> 0.26.1
Date: Thu, 12 Dec 2024 15:34:57 +0000
Message-ID: <364418.c2539303294@nixpkgs.nixlore.dev>
In-Reply-To: <364418@nixpkgs.nixlore.dev>
References: <364418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364418#issuecomment-2539303294
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-364418-to-release-24.11 origin/release-24.11
cd .worktree/backport-364418-to-release-24.11
git switch --create backport-364418-to-release-24.11
git cherry-pick -x 88d83bed827c804af49853437ac164e49ed9922a
```
