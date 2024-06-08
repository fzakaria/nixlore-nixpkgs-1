From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop-beta: 7.10.0-beta.1 -> 7.12.0-beta.2
Date: Sat, 08 Jun 2024 20:56:59 +0000
Message-ID: <316627.c2156180764@nixpkgs.nixlore.dev>
In-Reply-To: <316627@nixpkgs.nixlore.dev>
References: <316627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316627#issuecomment-2156180764
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-316627-to-release-23.11 origin/release-23.11
cd .worktree/backport-316627-to-release-23.11
git switch --create backport-316627-to-release-23.11
git cherry-pick -x 36963cc30be8f4d90d6df862d42f189ed6a4c0ef
```
