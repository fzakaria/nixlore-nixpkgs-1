From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renode-unstable: 1.15.0+20240603gitf830e6345 -> 1.15.0+20240609git09f623310
Date: Mon, 10 Jun 2024 14:27:47 +0000
Message-ID: <318601.c2158522220@nixpkgs.nixlore.dev>
In-Reply-To: <318601@nixpkgs.nixlore.dev>
References: <318601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318601#issuecomment-2158522220
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-318601-to-release-24.05 origin/release-24.05
cd .worktree/backport-318601-to-release-24.05
git switch --create backport-318601-to-release-24.05
git cherry-pick -x 17656d76847cdfb0949788b54187ad6d4f075d36
```
