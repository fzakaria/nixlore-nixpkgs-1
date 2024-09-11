From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: 0.2024.08.20.08.02.stable_00 -> 0.2024.09.03.08.02.stable_03
Date: Wed, 11 Sep 2024 09:49:49 +0000
Message-ID: <340319.c2343170033@nixpkgs.nixlore.dev>
In-Reply-To: <340319@nixpkgs.nixlore.dev>
References: <340319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340319#issuecomment-2343170033
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-340319-to-release-24.05 origin/release-24.05
cd .worktree/backport-340319-to-release-24.05
git switch --create backport-340319-to-release-24.05
git cherry-pick -x 002e1de819331afb92a35f92d66b2eca9642a340
```
