From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/chhoto-url: init module
Date: Fri, 18 Jul 2025 11:32:53 +0000
Message-ID: <424630.c3089174075@nixpkgs.nixlore.dev>
In-Reply-To: <424630@nixpkgs.nixlore.dev>
References: <424630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424630#issuecomment-3089174075
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-424630-to-release-25.05 origin/release-25.05
cd .worktree/backport-424630-to-release-25.05
git switch --create backport-424630-to-release-25.05
git cherry-pick -x 396614dd55e86fe0dd57507e728c6c313858f233 55e6f26bff0266a9276eb5f146e1da04d8c15d83 b6ebd3bac96cc9bb55c3ad337a38de49ddec875b
```
