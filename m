From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpupower: add which to nativeBuildInputs
Date: Mon, 23 Dec 2024 00:26:14 +0000
Message-ID: <362044.c2558681236@nixpkgs.nixlore.dev>
In-Reply-To: <362044@nixpkgs.nixlore.dev>
References: <362044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362044#issuecomment-2558681236
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-362044-to-release-24.11 origin/release-24.11
cd .worktree/backport-362044-to-release-24.11
git switch --create backport-362044-to-release-24.11
git cherry-pick -x bd3ea645591cd61e8140067b459e974f756b528a
```
