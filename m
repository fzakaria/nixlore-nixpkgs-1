From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.80.0 -> 1.80.2
Date: Fri, 14 Feb 2025 12:02:15 +0000
Message-ID: <381972.c2659156793@nixpkgs.nixlore.dev>
In-Reply-To: <381972@nixpkgs.nixlore.dev>
References: <381972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381972#issuecomment-2659156793
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-381972-to-release-24.11 origin/release-24.11
cd .worktree/backport-381972-to-release-24.11
git switch --create backport-381972-to-release-24.11
git cherry-pick -x e0a1e676b5c82dc4356e9017ec93e9eee78b3825
```
