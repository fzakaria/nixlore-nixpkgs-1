From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.41 -> 2.41.1
Date: Sun, 20 Jul 2025 19:54:46 +0000
Message-ID: <422015.c3094735740@nixpkgs.nixlore.dev>
In-Reply-To: <422015@nixpkgs.nixlore.dev>
References: <422015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422015#issuecomment-3094735740
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-422015-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-422015-to-staging-25.05
git switch --create backport-422015-to-staging-25.05
git cherry-pick -x e6b8ad33ff67c8dfd87d64876babd0c6db2e05f4
```
