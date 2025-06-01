From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: disable flaky test
Date: Sun, 01 Jun 2025 07:54:01 +0000
Message-ID: <412623.c2926760083@nixpkgs.nixlore.dev>
In-Reply-To: <412623@nixpkgs.nixlore.dev>
References: <412623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412623#issuecomment-2926760083
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-412623-to-release-25.05 origin/release-25.05
cd .worktree/backport-412623-to-release-25.05
git switch --create backport-412623-to-release-25.05
git cherry-pick -x 428a14cb18a2630787da4d0395bc49230450ce28
```
