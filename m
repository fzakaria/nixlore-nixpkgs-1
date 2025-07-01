From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: 2025.5.1 -> 2025.6.0
Date: Tue, 01 Jul 2025 11:19:12 +0000
Message-ID: <420516.c3023496262@nixpkgs.nixlore.dev>
In-Reply-To: <420516@nixpkgs.nixlore.dev>
References: <420516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420516#issuecomment-3023496262
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-420516-to-release-25.05 origin/release-25.05
cd .worktree/backport-420516-to-release-25.05
git switch --create backport-420516-to-release-25.05
git cherry-pick -x 7dab3f1b3662b5b43bbb1e3a10f40b8c3fb9521b 52f1b45583d1877ca09e522c0928bd7b3370c775
```
