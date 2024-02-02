From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rdkit: 2023.09.3 -> 2023.09.4
Date: Fri, 02 Feb 2024 13:05:57 +0000
Message-ID: <285284.c1923765261@nixpkgs.nixlore.dev>
In-Reply-To: <285284@nixpkgs.nixlore.dev>
References: <285284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285284#issuecomment-1923765261
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-285284-to-release-23.11 origin/release-23.11
cd .worktree/backport-285284-to-release-23.11
git switch --create backport-285284-to-release-23.11
git cherry-pick -x 3724e58fce64d74c69555d04c3239dfe6de008f7
```
