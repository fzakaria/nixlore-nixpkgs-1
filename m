From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxvk_2: 2.5 -> 2.5.1
Date: Tue, 19 Nov 2024 20:56:22 +0000
Message-ID: <357295.c2486736025@nixpkgs.nixlore.dev>
In-Reply-To: <357295@nixpkgs.nixlore.dev>
References: <357295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357295#issuecomment-2486736025
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-357295-to-release-24.11 origin/release-24.11
cd .worktree/backport-357295-to-release-24.11
git switch --create backport-357295-to-release-24.11
git cherry-pick -x 9cfd9e48303b733af09e1b168598b7f06ba63627
```
