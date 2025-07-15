From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valkey: 8.1.2 -> 8.1.3
Date: Tue, 15 Jul 2025 09:21:38 +0000
Message-ID: <423497.c3072856520@nixpkgs.nixlore.dev>
In-Reply-To: <423497@nixpkgs.nixlore.dev>
References: <423497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423497#issuecomment-3072856520
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-423497-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-423497-to-staging-25.05
git switch --create backport-423497-to-staging-25.05
git cherry-pick -x ed6e15210393167a9692638ab4857f82206ede5f
```
