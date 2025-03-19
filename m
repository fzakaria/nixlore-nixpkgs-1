From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tarpaulin: 0.32.1 -> 0.32.3
Date: Wed, 19 Mar 2025 14:30:15 +0000
Message-ID: <390367.c2736858185@nixpkgs.nixlore.dev>
In-Reply-To: <390367@nixpkgs.nixlore.dev>
References: <390367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390367#issuecomment-2736858185
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-390367-to-release-24.11 origin/release-24.11
cd .worktree/backport-390367-to-release-24.11
git switch --create backport-390367-to-release-24.11
git cherry-pick -x 3ad0f73babddfe9384418cef32049f840db75ef1
```
