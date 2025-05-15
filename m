From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tidy-sarif: 0.7.0 -> 0.8.0
Date: Thu, 15 May 2025 17:06:06 +0000
Message-ID: <407333.c2884513525@nixpkgs.nixlore.dev>
In-Reply-To: <407333@nixpkgs.nixlore.dev>
References: <407333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407333#issuecomment-2884513525
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-407333-to-release-24.11 origin/release-24.11
cd .worktree/backport-407333-to-release-24.11
git switch --create backport-407333-to-release-24.11
git cherry-pick -x 9b6767a28604a6ad981745083124fd07381a7599
```
