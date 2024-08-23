From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 23.0.1 -> 24.0.0
Date: Fri, 23 Aug 2024 08:49:53 +0000
Message-ID: <336377.c2306614334@nixpkgs.nixlore.dev>
In-Reply-To: <336377@nixpkgs.nixlore.dev>
References: <336377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336377#issuecomment-2306614334
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-336377-to-release-24.05 origin/release-24.05
cd .worktree/backport-336377-to-release-24.05
git switch --create backport-336377-to-release-24.05
git cherry-pick -x 59ff74f36d5ff9e235d4a7022fd2f620b3fcb513
```
