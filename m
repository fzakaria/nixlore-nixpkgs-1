From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby: 3.1.6 -> 3.1.7, 3.2.6 -> 3.2.8
Date: Sun, 30 Mar 2025 19:38:39 +0000
Message-ID: <393396.c2764713667@nixpkgs.nixlore.dev>
In-Reply-To: <393396@nixpkgs.nixlore.dev>
References: <393396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393396#issuecomment-2764713667
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-393396-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-393396-to-staging-24.11
git switch --create backport-393396-to-staging-24.11
git cherry-pick -x 9fd9dd5770e8678c13acb1aa28c18508401a255c 92248bd873bfe06aa61d0d42b6891433fb4a6fb2
```
