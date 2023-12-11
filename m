From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: Update
Date: Mon, 11 Dec 2023 23:17:42 +0000
Message-ID: <273412.c1851048440@nixpkgs.nixlore.dev>
In-Reply-To: <273412@nixpkgs.nixlore.dev>
References: <273412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273412#issuecomment-1851048440
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-273412-to-release-23.11 origin/release-23.11
cd .worktree/backport-273412-to-release-23.11
git switch --create backport-273412-to-release-23.11
git cherry-pick -x 9692c0f88a7b68f9a7631d0e88c51a5866f4f0b6
```
