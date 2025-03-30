From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_3_3: 3.3.6 -> 3.3.7
Date: Sun, 30 Mar 2025 19:38:12 +0000
Message-ID: <375294.c2764713540@nixpkgs.nixlore.dev>
In-Reply-To: <375294@nixpkgs.nixlore.dev>
References: <375294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375294#issuecomment-2764713540
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-375294-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-375294-to-staging-24.11
git switch --create backport-375294-to-staging-24.11
git cherry-pick -x ff3c87a179ba85a63971bb5d6a8231b3723e5e61
```
