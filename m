From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: 0.2024.09.10.08.02.stable_01 -> 0.2024.09.17.08.02.stable_01
Date: Fri, 20 Sep 2024 21:59:37 +0000
Message-ID: <343244.c2364672789@nixpkgs.nixlore.dev>
In-Reply-To: <343244@nixpkgs.nixlore.dev>
References: <343244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343244#issuecomment-2364672789
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-343244-to-release-24.05 origin/release-24.05
cd .worktree/backport-343244-to-release-24.05
git switch --create backport-343244-to-release-24.05
git cherry-pick -x c4b9fe09f4515746fb92217cee7591aaa5271d62
```
