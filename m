From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kmonad: create determinate symlinks
Date: Thu, 02 Jan 2025 18:21:01 +0000
Message-ID: <370053.c2568184704@nixpkgs.nixlore.dev>
In-Reply-To: <370053@nixpkgs.nixlore.dev>
References: <370053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370053#issuecomment-2568184704
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-370053-to-release-24.11 origin/release-24.11
cd .worktree/backport-370053-to-release-24.11
git switch --create backport-370053-to-release-24.11
git cherry-pick -x 9695e75dde3197dd10e3a4d9883e2daaeb6ee2f7
```
