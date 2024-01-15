From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] bluez: cherry-pick upstream fix for devices not pairing sometimes
Date: Mon, 15 Jan 2024 14:43:03 +0000
Message-ID: <271864.c1892304953@nixpkgs.nixlore.dev>
In-Reply-To: <271864@nixpkgs.nixlore.dev>
References: <271864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271864#issuecomment-1892304953
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-23.11
git worktree add -d .worktree/backport-271864-to-staging-23.11 origin/staging-23.11
cd .worktree/backport-271864-to-staging-23.11
git switch --create backport-271864-to-staging-23.11
git cherry-pick -x c583ee748a91b1da9ef36e8da5e565b7f114703f
```
