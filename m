From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-workspace: 1.8.0 -> 1.9.0
Date: Sun, 23 Feb 2025 10:58:02 +0000
Message-ID: <384126.c2676774995@nixpkgs.nixlore.dev>
In-Reply-To: <384126@nixpkgs.nixlore.dev>
References: <384126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384126#issuecomment-2676774995
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-384126-to-release-24.11 origin/release-24.11
cd .worktree/backport-384126-to-release-24.11
git switch --create backport-384126-to-release-24.11
git cherry-pick -x 2654e2a0eda6ccba38b00191097c7aa3110f6900 50bd78f8b75bab99cf81776fd767ee636eca759f
```
