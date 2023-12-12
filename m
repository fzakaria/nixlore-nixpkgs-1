From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: fix cuda_compat missing a autoPatchElfIgnoreMissingDep
Date: Tue, 12 Dec 2023 14:05:05 +0000
Message-ID: <273748.c1852102134@nixpkgs.nixlore.dev>
In-Reply-To: <273748@nixpkgs.nixlore.dev>
References: <273748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273748#issuecomment-1852102134
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-273748-to-release-23.11 origin/release-23.11
cd .worktree/backport-273748-to-release-23.11
git switch --create backport-273748-to-release-23.11
git cherry-pick -x a3ac436cfb2d494729ad40d75e4762dc3c4de83b
```
