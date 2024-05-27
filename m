From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: sync with llvmPackages_17
Date: Mon, 27 May 2024 19:43:51 +0000
Message-ID: <272928.c2133980951@nixpkgs.nixlore.dev>
In-Reply-To: <272928@nixpkgs.nixlore.dev>
References: <272928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272928#issuecomment-2133980951
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-272928-to-release-23.11 origin/release-23.11
cd .worktree/backport-272928-to-release-23.11
git switch --create backport-272928-to-release-23.11
git cherry-pick -x 5ec25fa1d4dbc6d6bb5e8cb32b945d28f43f6cca
```
