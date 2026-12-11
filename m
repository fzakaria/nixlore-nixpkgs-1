From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] esphome: 2026.11.2 -> 2026.11.3
Date: Fri, 11 Dec 2026 22:16:14 +0000
Message-ID: <600956.c7636675321@nixpkgs.nixlore.dev>
In-Reply-To: <600956@nixpkgs.nixlore.dev>
References: <600956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600956#issuecomment-7636675321
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-600956-to-release-26.05 origin/release-26.05
cd .worktree/backport-600956-to-release-26.05
git switch --create backport-600956-to-release-26.05
git cherry-pick -x 352e703e1db8d771994261aec4361abe53b6af49 f855812dda774373792be6ec916d8ec568218d93
```
