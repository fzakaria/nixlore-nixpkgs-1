From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopls: 0.19.0 -> 0.19.1
Date: Fri, 20 Jun 2025 12:03:14 +0000
Message-ID: <418386.c2991268652@nixpkgs.nixlore.dev>
In-Reply-To: <418386@nixpkgs.nixlore.dev>
References: <418386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418386#issuecomment-2991268652
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-418386-to-release-25.05 origin/release-25.05
cd .worktree/backport-418386-to-release-25.05
git switch --create backport-418386-to-release-25.05
git cherry-pick -x 1f723dc7f66e59b9761c307d59438776c0b727d1
```
