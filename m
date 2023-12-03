From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-mongodb-exporter: fix service ExecStart
Date: Sun, 03 Dec 2023 14:36:06 +0000
Message-ID: <271835.c1837501764@nixpkgs.nixlore.dev>
In-Reply-To: <271835@nixpkgs.nixlore.dev>
References: <271835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271835#issuecomment-1837501764
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-271835-to-release-23.11 origin/release-23.11
cd .worktree/backport-271835-to-release-23.11
git switch --create backport-271835-to-release-23.11
git cherry-pick -x 3c4370ca2faba1d6254360d17c72af30c53554ee
```
