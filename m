From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: accept a list of extraFlags
Date: Fri, 16 Aug 2024 10:59:04 +0000
Message-ID: <327476.c2293294986@nixpkgs.nixlore.dev>
In-Reply-To: <327476@nixpkgs.nixlore.dev>
References: <327476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327476#issuecomment-2293294986
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-327476-to-release-24.05 origin/release-24.05
cd .worktree/backport-327476-to-release-24.05
git switch --create backport-327476-to-release-24.05
git cherry-pick -x cc2790ff1ed42d625bfe9073c390c215b8b52e72
```
