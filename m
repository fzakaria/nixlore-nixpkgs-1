From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipeline: 2.0.3 -> 2.1.0
Date: Fri, 13 Dec 2024 22:02:16 +0000
Message-ID: <364514.c2542453054@nixpkgs.nixlore.dev>
In-Reply-To: <364514@nixpkgs.nixlore.dev>
References: <364514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364514#issuecomment-2542453054
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-364514-to-release-24.11 origin/release-24.11
cd .worktree/backport-364514-to-release-24.11
git switch --create backport-364514-to-release-24.11
git cherry-pick -x 92474f1884acd53d0847158555eed0da0a4673cd 5f843d975e8c091381f0cde1e4a05eff36438313 29e21a8d047c96542b30c9d119eee3e14774a32c
```
