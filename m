From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "ci/compare: Bring back nix stats comparison"
Date: Thu, 01 May 2025 21:03:46 +0000
Message-ID: <403448.c2845773505@nixpkgs.nixlore.dev>
In-Reply-To: <403448@nixpkgs.nixlore.dev>
References: <403448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403448#issuecomment-2845773505
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-403448-to-release-24.11 origin/release-24.11
cd .worktree/backport-403448-to-release-24.11
git switch --create backport-403448-to-release-24.11
git cherry-pick -x a3520e957782c879440560180cd25c967d54364f
```
