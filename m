From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release: block on `aarch64` on `*-darwin` channels
Date: Sun, 10 Nov 2024 14:19:58 +0000
Message-ID: <262038.c2466754740@nixpkgs.nixlore.dev>
In-Reply-To: <262038@nixpkgs.nixlore.dev>
References: <262038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262038#issuecomment-2466754740
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-262038-to-release-24.05 origin/release-24.05
cd .worktree/backport-262038-to-release-24.05
git switch --create backport-262038-to-release-24.05
git cherry-pick -x 1fa9b80b0afda2728b808828eed97dfa4db0668a
```
