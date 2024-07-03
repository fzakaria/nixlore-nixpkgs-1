From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pomerium: 0.26.0 -> 0.26.1
Date: Wed, 03 Jul 2024 07:36:42 +0000
Message-ID: <324159.c2205303133@nixpkgs.nixlore.dev>
In-Reply-To: <324159@nixpkgs.nixlore.dev>
References: <324159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324159#issuecomment-2205303133
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-324159-to-release-24.05 origin/release-24.05
cd .worktree/backport-324159-to-release-24.05
git switch --create backport-324159-to-release-24.05
git cherry-pick -x 5d243483af17a6ce8fcd5004e5ad7f165ced1a2f
```
