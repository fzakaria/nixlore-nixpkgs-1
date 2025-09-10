From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-git: 0.9.0 -> 0.10.0, modernize
Date: Wed, 10 Sep 2025 11:20:12 +0000
Message-ID: <424430.c3274510433@nixpkgs.nixlore.dev>
In-Reply-To: <424430@nixpkgs.nixlore.dev>
References: <424430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424430#issuecomment-3274510433
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-424430-to-release-25.05 origin/release-25.05
cd .worktree/backport-424430-to-release-25.05
git switch --create backport-424430-to-release-25.05
git cherry-pick -x 92db76bf5e378d0c9ba41728014be4c3e8b731e4
```
