From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sanjuuni: 0.4 -> 0.5, modernize
Date: Sun, 14 Jul 2024 01:34:23 +0000
Message-ID: <323251.c2227160183@nixpkgs.nixlore.dev>
In-Reply-To: <323251@nixpkgs.nixlore.dev>
References: <323251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323251#issuecomment-2227160183
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-323251-to-release-24.05 origin/release-24.05
cd .worktree/backport-323251-to-release-24.05
git switch --create backport-323251-to-release-24.05
git cherry-pick -x ed8078b92dcefa7b8e499b877546ab21adddf9fa 4e3a06726aa784543af54d86d88ef19ded01c378 ff931a64add1e5b442cfa543336f1b6e60558125
```
