From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-modules: 0.19.1 -> 0.20.2
Date: Wed, 11 Dec 2024 13:00:10 +0000
Message-ID: <362239.c2535927287@nixpkgs.nixlore.dev>
In-Reply-To: <362239@nixpkgs.nixlore.dev>
References: <362239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362239#issuecomment-2535927287
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-362239-to-release-24.05 origin/release-24.05
cd .worktree/backport-362239-to-release-24.05
git switch --create backport-362239-to-release-24.05
git cherry-pick -x 2843169b006a16a0237f933369c9752d887b04be
```
