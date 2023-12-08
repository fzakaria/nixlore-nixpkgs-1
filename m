From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrangler: support darwin and arm64
Date: Fri, 08 Dec 2023 07:49:50 +0000
Message-ID: <272211.c1846714770@nixpkgs.nixlore.dev>
In-Reply-To: <272211@nixpkgs.nixlore.dev>
References: <272211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272211#issuecomment-1846714770
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-272211-to-release-23.11 origin/release-23.11
cd .worktree/backport-272211-to-release-23.11
git switch --create backport-272211-to-release-23.11
git cherry-pick -x a3a1a7e25891916d0eaff5463e2df214d1fdd93b
```
