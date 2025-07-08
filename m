From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] git: 2.50.0 -> 2.50.1
Date: Tue, 08 Jul 2025 22:38:13 +0000
Message-ID: <423553.c3050470480@nixpkgs.nixlore.dev>
In-Reply-To: <423553@nixpkgs.nixlore.dev>
References: <423553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423553#issuecomment-3050470480
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-423553-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-423553-to-staging-25.05
git switch --create backport-423553-to-staging-25.05
git cherry-pick -x 6c00ea29367c467054680f7a603305e2c8c16321
```
