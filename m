From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplex-chat-desktop: 6.0.4 -> 6.0.5
Date: Mon, 30 Sep 2024 03:22:02 +0000
Message-ID: <345114.c2381925944@nixpkgs.nixlore.dev>
In-Reply-To: <345114@nixpkgs.nixlore.dev>
References: <345114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345114#issuecomment-2381925944
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-345114-to-release-24.05 origin/release-24.05
cd .worktree/backport-345114-to-release-24.05
git switch --create backport-345114-to-release-24.05
git cherry-pick -x 8bab23b22dc269b32713690718ff2e92d22fa3b7
```
