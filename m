From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: 0.2024.12.03.08.02.stable_04 -> 0.2024.12.10.15.55.stable_02
Date: Thu, 12 Dec 2024 08:32:39 +0000
Message-ID: <364374.c2538185245@nixpkgs.nixlore.dev>
In-Reply-To: <364374@nixpkgs.nixlore.dev>
References: <364374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364374#issuecomment-2538185245
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-364374-to-release-24.05 origin/release-24.05
cd .worktree/backport-364374-to-release-24.05
git switch --create backport-364374-to-release-24.05
git cherry-pick -x 2d7433ab7997b33a1dacbd11306abbd0510d286c
```
