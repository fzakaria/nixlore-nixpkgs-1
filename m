From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update various outddated homepage references
Date: Mon, 17 Jun 2024 10:29:30 +0000
Message-ID: <320380.c2172999690@nixpkgs.nixlore.dev>
In-Reply-To: <320380@nixpkgs.nixlore.dev>
References: <320380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320380#issuecomment-2172999690
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-320380-to-release-24.05 origin/release-24.05
cd .worktree/backport-320380-to-release-24.05
git switch --create backport-320380-to-release-24.05
git cherry-pick -x 0f5b04859037f59a0df1dd7e62cba4994b6f1ed3 e3a9b942b8b49cda4cfe046bd6c426f5cdd405ce 5b7eece87ae950a6dda9af3e611ee5b039adca3b
```
