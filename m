From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.curio: disable flaky test
Date: Tue, 02 Jul 2024 18:44:14 +0000
Message-ID: <312874.c2204059791@nixpkgs.nixlore.dev>
In-Reply-To: <312874@nixpkgs.nixlore.dev>
References: <312874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312874#issuecomment-2204059791
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.05
git worktree add -d .worktree/backport-312874-to-staging-24.05 origin/staging-24.05
cd .worktree/backport-312874-to-staging-24.05
git switch --create backport-312874-to-staging-24.05
git cherry-pick -x 79ca5a6f55252da38530c00038cb7cc348b746b7
```
