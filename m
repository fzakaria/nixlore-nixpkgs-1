From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 15.0.0 -> 15.0.1
Date: Sat, 02 Dec 2023 12:35:54 +0000
Message-ID: <271511.c1837138518@nixpkgs.nixlore.dev>
In-Reply-To: <271511@nixpkgs.nixlore.dev>
References: <271511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271511#issuecomment-1837138518
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-271511-to-release-23.11 origin/release-23.11
cd .worktree/backport-271511-to-release-23.11
git switch --create backport-271511-to-release-23.11
git cherry-pick -x 339a90f30bf2777229f53ec08777df812a537187
```
