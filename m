From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_16.libclc: fix cross eval
Date: Mon, 27 May 2024 19:46:13 +0000
Message-ID: <269270.c2133982924@nixpkgs.nixlore.dev>
In-Reply-To: <269270@nixpkgs.nixlore.dev>
References: <269270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269270#issuecomment-2133982924
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-269270-to-release-23.11 origin/release-23.11
cd .worktree/backport-269270-to-release-23.11
git switch --create backport-269270-to-release-23.11
git cherry-pick -x 8b68c650d882f0935f1c7e184f0a2a7e339d4a6d
```
