From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: 3.8.1 -> 3.8.2
Date: Fri, 24 Nov 2023 17:27:06 +0000
Message-ID: <268491.c1825943122@nixpkgs.nixlore.dev>
In-Reply-To: <268491@nixpkgs.nixlore.dev>
References: <268491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268491#issuecomment-1825943122
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-23.05
git worktree add -d .worktree/backport-268491-to-staging-23.05 origin/staging-23.05
cd .worktree/backport-268491-to-staging-23.05
git switch --create backport-268491-to-staging-23.05
git cherry-pick -x 2707f6791a51fa4e20fa1ae7a8202d884b8d2369
```
