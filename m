From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutls: 3.8.3 -> 3.8.4 (medium security)
Date: Sun, 24 Mar 2024 06:09:36 +0000
Message-ID: <297657.c2016706793@nixpkgs.nixlore.dev>
In-Reply-To: <297657@nixpkgs.nixlore.dev>
References: <297657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297657#issuecomment-2016706793
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-23.11
git worktree add -d .worktree/backport-297657-to-staging-23.11 origin/staging-23.11
cd .worktree/backport-297657-to-staging-23.11
git switch --create backport-297657-to-staging-23.11
git cherry-pick -x b6d2a4294e4b9452bdc930932902a61e35382224 f5487165d689a157e0c44e242a18d051e2b4f3b4
```
