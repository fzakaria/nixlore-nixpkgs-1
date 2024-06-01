From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitnuro: add aarch64-linux support
Date: Sat, 01 Jun 2024 19:38:44 +0000
Message-ID: <316345.c2143561495@nixpkgs.nixlore.dev>
In-Reply-To: <316345@nixpkgs.nixlore.dev>
References: <316345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316345#issuecomment-2143561495
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-316345-to-release-24.05 origin/release-24.05
cd .worktree/backport-316345-to-release-24.05
git switch --create backport-316345-to-release-24.05
git cherry-pick -x fb63b3bb393b513508ddd81207d9844181e77106
```
