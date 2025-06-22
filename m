From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaults: 0.9.0 -> 0.10.0
Date: Sun, 22 Jun 2025 15:47:05 +0000
Message-ID: <418775.c2994285446@nixpkgs.nixlore.dev>
In-Reply-To: <418775@nixpkgs.nixlore.dev>
References: <418775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418775#issuecomment-2994285446
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-418775-to-release-25.05 origin/release-25.05
cd .worktree/backport-418775-to-release-25.05
git switch --create backport-418775-to-release-25.05
git cherry-pick -x e847a969ce43aa609e6fdc1b33287e68e8bf78cb
```
