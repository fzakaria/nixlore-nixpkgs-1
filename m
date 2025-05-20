From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: use secure_getenv for loading locale archive
Date: Tue, 20 May 2025 02:10:47 +0000
Message-ID: <407951.c2892705328@nixpkgs.nixlore.dev>
In-Reply-To: <407951@nixpkgs.nixlore.dev>
References: <407951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407951#issuecomment-2892705328
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-407951-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-407951-to-staging-24.11
git switch --create backport-407951-to-staging-24.11
git cherry-pick -x 2f4c74906d9e0d3c32a3a4e1db38f20a2c1501ad
```
