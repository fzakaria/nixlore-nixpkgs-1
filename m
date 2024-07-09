From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.xlib: don't use nose
Date: Tue, 09 Jul 2024 19:38:55 +0000
Message-ID: <325872.c2218504908@nixpkgs.nixlore.dev>
In-Reply-To: <325872@nixpkgs.nixlore.dev>
References: <325872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325872#issuecomment-2218504908
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-325872-to-release-24.05 origin/release-24.05
cd .worktree/backport-325872-to-release-24.05
git switch --create backport-325872-to-release-24.05
git cherry-pick -x 6c82ba40136f0191f53a31d69def74c4a3b0a8ce 78f943535f499c87972213eb44943c915a5b31fe
```
