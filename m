From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 1.0.0 -> 1.1.3
Date: Wed, 25 Jun 2025 05:07:36 +0000
Message-ID: <419561.c3003329074@nixpkgs.nixlore.dev>
In-Reply-To: <419561@nixpkgs.nixlore.dev>
References: <419561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419561#issuecomment-3003329074
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-419561-to-release-25.05 origin/release-25.05
cd .worktree/backport-419561-to-release-25.05
git switch --create backport-419561-to-release-25.05
git cherry-pick -x b88508efe084e550c2edb5e7da56a8de252934eb
```
