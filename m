From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-bin: 134.0.1-1 -> 135.0-1
Date: Wed, 12 Feb 2025 19:59:23 +0000
Message-ID: <381236.c2654719341@nixpkgs.nixlore.dev>
In-Reply-To: <381236@nixpkgs.nixlore.dev>
References: <381236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381236#issuecomment-2654719341
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-381236-to-release-24.11 origin/release-24.11
cd .worktree/backport-381236-to-release-24.11
git switch --create backport-381236-to-release-24.11
git cherry-pick -x d0fc0a6201659c3bd67ef091dae293f56046ce2f
```
