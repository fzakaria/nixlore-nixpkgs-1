From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-bin: 0.18.0 -> 0.19.0
Date: Mon, 11 Dec 2023 15:25:07 +0000
Message-ID: <272637.c1850301847@nixpkgs.nixlore.dev>
In-Reply-To: <272637@nixpkgs.nixlore.dev>
References: <272637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272637#issuecomment-1850301847
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-272637-to-release-23.11 origin/release-23.11
cd .worktree/backport-272637-to-release-23.11
git switch --create backport-272637-to-release-23.11
git cherry-pick -x e5d396dad7ad7ed53cdf4b8b1f41536abbb8377c
```
