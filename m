From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flake: fix `nix flake check --all-systems --no-build` again
Date: Wed, 02 Apr 2025 18:49:46 +0000
Message-ID: <395520.c2773422578@nixpkgs.nixlore.dev>
In-Reply-To: <395520@nixpkgs.nixlore.dev>
References: <395520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395520#issuecomment-2773422578
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-395520-to-release-24.11 origin/release-24.11
cd .worktree/backport-395520-to-release-24.11
git switch --create backport-395520-to-release-24.11
git cherry-pick -x 082e8798ea8ab0832bf9c502361c7885f5769f96 7d2e5370e2ab87c51140216b55fada0ab76f48f5 09a54c33e716a575d590b9e1e3150eba307034a6
```
