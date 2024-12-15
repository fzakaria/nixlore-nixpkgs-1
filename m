From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg-gvm: 22.6.5 -> 22.6.6
Date: Sun, 15 Dec 2024 12:37:50 +0000
Message-ID: <365324.c2543857548@nixpkgs.nixlore.dev>
In-Reply-To: <365324@nixpkgs.nixlore.dev>
References: <365324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365324#issuecomment-2543857548
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-365324-to-release-24.11 origin/release-24.11
cd .worktree/backport-365324-to-release-24.11
git switch --create backport-365324-to-release-24.11
git cherry-pick -x c03a1781b1ffaace345d7781638f5711998733fc
```
