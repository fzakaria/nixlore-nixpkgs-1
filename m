From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop(aarch64-linux): 7.36.0 -> 7.46.0-1 from COPR
Date: Mon, 17 Mar 2025 15:57:37 +0000
Message-ID: <384032.c2730048657@nixpkgs.nixlore.dev>
In-Reply-To: <384032@nixpkgs.nixlore.dev>
References: <384032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384032#issuecomment-2730048657
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-384032-to-release-24.11 origin/release-24.11
cd .worktree/backport-384032-to-release-24.11
git switch --create backport-384032-to-release-24.11
git cherry-pick -x 3348d8a2977075e84d6b3023c4a833a432836810
```
