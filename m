From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,ungoogled-}chromium: 119.0.6045.159 -> 119.0.6045.199
Date: Thu, 30 Nov 2023 22:06:05 +0000
Message-ID: <271033.c1834636991@nixpkgs.nixlore.dev>
In-Reply-To: <271033@nixpkgs.nixlore.dev>
References: <271033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271033#issuecomment-1834636991
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-271033-to-release-23.05 origin/release-23.05
cd .worktree/backport-271033-to-release-23.05
git switch --create backport-271033-to-release-23.05
git cherry-pick -x 47ce8a69bf970f271b2397cdc5820740d3fd8255 121c6e2dbeab80754797e334de5d2efb1cc0f576 1940f323661495d71cac8981b267c1f5dfa23794
```
