From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-tools: 1.220.0 -> 1.221.0
Date: Fri, 29 Nov 2024 15:48:18 +0000
Message-ID: <359634.c2508063370@nixpkgs.nixlore.dev>
In-Reply-To: <359634@nixpkgs.nixlore.dev>
References: <359634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359634#issuecomment-2508063370
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-359634-to-release-24.11 origin/release-24.11
cd .worktree/backport-359634-to-release-24.11
git switch --create backport-359634-to-release-24.11
git cherry-pick -x c33e7bf9b4e04674622fcbdf3330e02cd5c3af24
```
