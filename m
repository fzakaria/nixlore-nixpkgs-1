From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 9.1.1111 -> 9.1.1122
Date: Wed, 26 Feb 2025 00:56:25 +0000
Message-ID: <383314.c2683625534@nixpkgs.nixlore.dev>
In-Reply-To: <383314@nixpkgs.nixlore.dev>
References: <383314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383314#issuecomment-2683625534
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-383314-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-383314-to-staging-24.11
git switch --create backport-383314-to-staging-24.11
git cherry-pick -x 1e6c310bc4466679e7a51da1871551a3d02b07cd
```
