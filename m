From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wstunnel: 10.2.0 -> 10.3.0
Date: Sat, 30 Aug 2025 18:30:16 +0000
Message-ID: <407289.c3239445770@nixpkgs.nixlore.dev>
In-Reply-To: <407289@nixpkgs.nixlore.dev>
References: <407289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407289#issuecomment-3239445770
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-407289-to-release-25.05 origin/release-25.05
cd .worktree/backport-407289-to-release-25.05
git switch --create backport-407289-to-release-25.05
git cherry-pick -x dcd87ceb5327738e878fa11bc0b6311f2b11949f
```
