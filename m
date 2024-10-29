From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: 0.2024.10.15.08.02.stable_03 -> 0.2024.10.23.14.49.stable_00
Date: Tue, 29 Oct 2024 21:26:48 +0000
Message-ID: <350987.c2445361372@nixpkgs.nixlore.dev>
In-Reply-To: <350987@nixpkgs.nixlore.dev>
References: <350987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350987#issuecomment-2445361372
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-350987-to-release-24.05 origin/release-24.05
cd .worktree/backport-350987-to-release-24.05
git switch --create backport-350987-to-release-24.05
git cherry-pick -x c8fe051f66104e458ec779b9e457dc8a267623cb
```
