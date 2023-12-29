From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: fix nginx routing to store and nix apps
Date: Fri, 29 Dec 2023 22:44:44 +0000
Message-ID: <277382.c1872377078@nixpkgs.nixlore.dev>
In-Reply-To: <277382@nixpkgs.nixlore.dev>
References: <277382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277382#issuecomment-1872377078
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-277382-to-release-23.05 origin/release-23.05
cd .worktree/backport-277382-to-release-23.05
git switch --create backport-277382-to-release-23.05
git cherry-pick -x bae5e6516269cc804974ef2d5f494d46f7a012c1
```
