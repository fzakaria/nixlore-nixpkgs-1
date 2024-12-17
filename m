From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: 0.2024.12.10.15.55.stable_02 -> 0.2024.12.10.15.55.stable_04
Date: Tue, 17 Dec 2024 15:37:18 +0000
Message-ID: <365821.c2548783216@nixpkgs.nixlore.dev>
In-Reply-To: <365821@nixpkgs.nixlore.dev>
References: <365821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365821#issuecomment-2548783216
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-365821-to-release-24.11 origin/release-24.11
cd .worktree/backport-365821-to-release-24.11
git switch --create backport-365821-to-release-24.11
git cherry-pick -x 4350adaf989db7fb699fa10ecf3765f09bfaeae8
```
