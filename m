From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wg-access-server: bugfix missing cfg dns.enabled
Date: Wed, 27 Nov 2024 17:05:21 +0000
Message-ID: <352839.c2504381746@nixpkgs.nixlore.dev>
In-Reply-To: <352839@nixpkgs.nixlore.dev>
References: <352839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352839#issuecomment-2504381746
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-352839-to-release-24.05 origin/release-24.05
cd .worktree/backport-352839-to-release-24.05
git switch --create backport-352839-to-release-24.05
git cherry-pick -x a58c8fee1e265904132803d4d4d8c1d9c56dee71
```
