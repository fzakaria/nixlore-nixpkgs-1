From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "flake: fix `nix flake check --all-systems --no-build` again"
Date: Wed, 02 Apr 2025 19:17:48 +0000
Message-ID: <395564.c2773484202@nixpkgs.nixlore.dev>
In-Reply-To: <395564@nixpkgs.nixlore.dev>
References: <395564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395564#issuecomment-2773484202
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-395564-to-release-24.11 origin/release-24.11
cd .worktree/backport-395564-to-release-24.11
git switch --create backport-395564-to-release-24.11
git cherry-pick -x 89a0c1b7675bb1852e4f9ea2a3f351da754653d0
```
