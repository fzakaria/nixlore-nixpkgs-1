From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: drop XEN on 32-bit
Date: Sat, 09 Dec 2023 19:57:52 +0000
Message-ID: <273169.c1848649348@nixpkgs.nixlore.dev>
In-Reply-To: <273169@nixpkgs.nixlore.dev>
References: <273169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273169#issuecomment-1848649348
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-273169-to-release-23.05 origin/release-23.05
cd .worktree/backport-273169-to-release-23.05
git switch --create backport-273169-to-release-23.05
git cherry-pick -x 096639c548e2b0256309c92c53542e052eaa3761
```
