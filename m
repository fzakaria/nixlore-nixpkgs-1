From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt: 0.69.1 -> 0.69.10
Date: Thu, 12 Dec 2024 15:20:48 +0000
Message-ID: <364314.c2539268149@nixpkgs.nixlore.dev>
In-Reply-To: <364314@nixpkgs.nixlore.dev>
References: <364314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364314#issuecomment-2539268149
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-364314-to-release-24.11 origin/release-24.11
cd .worktree/backport-364314-to-release-24.11
git switch --create backport-364314-to-release-24.11
git cherry-pick -x c9a3ceff92e84e6b3206f894fb3c2c88b96f496a
```
