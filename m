From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.setuptoolsBuildHook: delete broken setuptoolsShellHook
Date: Mon, 25 Mar 2024 05:14:33 +0000
Message-ID: <282649.c2017232982@nixpkgs.nixlore.dev>
In-Reply-To: <282649@nixpkgs.nixlore.dev>
References: <282649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282649#issuecomment-2017232982
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-23.11
git worktree add -d .worktree/backport-282649-to-staging-23.11 origin/staging-23.11
cd .worktree/backport-282649-to-staging-23.11
git switch --create backport-282649-to-staging-23.11
git cherry-pick -x 26ccdea3d777937f3dd9607b9b9e3853c996b406 d521f033032b9afa800f7752ecdf1dc093c52ee1
```
