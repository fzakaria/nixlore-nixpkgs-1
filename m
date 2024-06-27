From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.git: 2.23.0 -> 2.23.1 (hashes)
Date: Thu, 27 Jun 2024 21:10:59 +0000
Message-ID: <322977.c2195671865@nixpkgs.nixlore.dev>
In-Reply-To: <322977@nixpkgs.nixlore.dev>
References: <322977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322977#issuecomment-2195671865
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-322977-to-release-23.11 origin/release-23.11
cd .worktree/backport-322977-to-release-23.11
git switch --create backport-322977-to-release-23.11
git cherry-pick -x 5963e3123853906a143efa29a10fd0eb0802b225 c2ae5f647203a716c9d286d325c6c95bacfe7d70
```
