From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: 0.2025.06.25.08.12.stable_01 -> 0.2025.07.02.08.36.stable_02
Date: Sat, 05 Jul 2025 18:24:14 +0000
Message-ID: <422689.c3039532870@nixpkgs.nixlore.dev>
In-Reply-To: <422689@nixpkgs.nixlore.dev>
References: <422689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422689#issuecomment-3039532870
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-422689-to-release-25.05 origin/release-25.05
cd .worktree/backport-422689-to-release-25.05
git switch --create backport-422689-to-release-25.05
git cherry-pick -x 9d5a7b5abba591fd8f4bd5d61d1706805cbd34c4
```
