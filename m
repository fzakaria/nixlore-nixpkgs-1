From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttysvr: 0.3.3 -> 0.3.4
Date: Sat, 18 Jan 2025 23:08:32 +0000
Message-ID: <360806.c2600271157@nixpkgs.nixlore.dev>
In-Reply-To: <360806@nixpkgs.nixlore.dev>
References: <360806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360806#issuecomment-2600271157
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-360806-to-release-24.11 origin/release-24.11
cd .worktree/backport-360806-to-release-24.11
git switch --create backport-360806-to-release-24.11
git cherry-pick -x c0fd43c6d156cb006c64db51cba989f0fcc03902
```
