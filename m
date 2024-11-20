From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_20: 20.18.0 -> 20.18.1
Date: Wed, 20 Nov 2024 22:07:47 +0000
Message-ID: <357609.c2489635769@nixpkgs.nixlore.dev>
In-Reply-To: <357609@nixpkgs.nixlore.dev>
References: <357609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357609#issuecomment-2489635769
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-357609-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-357609-to-staging-24.11
git switch --create backport-357609-to-staging-24.11
git cherry-pick -x c91f75a39c419da555b55212d0c0a1053caf0cde
```
