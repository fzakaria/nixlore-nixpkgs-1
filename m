From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sftpgo: mark as unfreeRedistributable
Date: Wed, 29 May 2024 15:08:27 +0000
Message-ID: <315159.c2137651353@nixpkgs.nixlore.dev>
In-Reply-To: <315159@nixpkgs.nixlore.dev>
References: <315159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315159#issuecomment-2137651353
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-315159-to-release-24.05 origin/release-24.05
cd .worktree/backport-315159-to-release-24.05
git switch --create backport-315159-to-release-24.05
git cherry-pick -x 94ddddda61a7301a111aa9b36acc83c36fadd9bc
```
