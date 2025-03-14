From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-forecast: 0.2.0 -> 0.3.0
Date: Fri, 14 Mar 2025 15:53:41 +0000
Message-ID: <389735.c2725098902@nixpkgs.nixlore.dev>
In-Reply-To: <389735@nixpkgs.nixlore.dev>
References: <389735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389735#issuecomment-2725098902
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-389735-to-release-24.11 origin/release-24.11
cd .worktree/backport-389735-to-release-24.11
git switch --create backport-389735-to-release-24.11
git cherry-pick -x 22037f8a36610d09069207587ef512d1117c66e1
```
