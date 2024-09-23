From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: fix iOS/macOS builds in nix-shell
Date: Mon, 23 Sep 2024 12:30:05 +0000
Message-ID: <341470.c2368074825@nixpkgs.nixlore.dev>
In-Reply-To: <341470@nixpkgs.nixlore.dev>
References: <341470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341470#issuecomment-2368074825
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-341470-to-release-24.05 origin/release-24.05
cd .worktree/backport-341470-to-release-24.05
git switch --create backport-341470-to-release-24.05
git cherry-pick -x 492e603ecd14f51a61b9683181418e981267e5cc 8ab57cea8a2ce8b8f0ba12932980cba8b5be21a0
```
