From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: 2.26.3 -> 2.26.4
Date: Thu, 26 Jun 2025 04:45:50 +0000
Message-ID: <419839.c3007035143@nixpkgs.nixlore.dev>
In-Reply-To: <419839@nixpkgs.nixlore.dev>
References: <419839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419839#issuecomment-3007035143
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-419839-to-release-24.11 origin/release-24.11
cd .worktree/backport-419839-to-release-24.11
git switch --create backport-419839-to-release-24.11
git cherry-pick -x d968aa8c9ed500847a17ecb2448348660da6e7ad
```
