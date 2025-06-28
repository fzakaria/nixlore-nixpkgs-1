From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socklog: set __darwinAllowLocalNetworking
Date: Sat, 28 Jun 2025 07:47:35 +0000
Message-ID: <418239.c3015074107@nixpkgs.nixlore.dev>
In-Reply-To: <418239@nixpkgs.nixlore.dev>
References: <418239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418239#issuecomment-3015074107
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-418239-to-release-25.05 origin/release-25.05
cd .worktree/backport-418239-to-release-25.05
git switch --create backport-418239-to-release-25.05
git cherry-pick -x 38b0ac9a142e04cba7148b4e631696797599fb6a
```
