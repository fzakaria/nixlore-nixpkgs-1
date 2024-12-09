From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.73.91 -> 1.73.97
Date: Mon, 09 Dec 2024 21:28:46 +0000
Message-ID: <363052.c2529551314@nixpkgs.nixlore.dev>
In-Reply-To: <363052@nixpkgs.nixlore.dev>
References: <363052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363052#issuecomment-2529551314
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-363052-to-release-24.05 origin/release-24.05
cd .worktree/backport-363052-to-release-24.05
git switch --create backport-363052-to-release-24.05
git cherry-pick -x d87d5c25cd5128f0e0651542b5645bf9ece484c7
```
