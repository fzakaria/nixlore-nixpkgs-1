From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: 2024.2.2 -> 2024.2.5
Date: Tue, 19 Nov 2024 02:31:59 +0000
Message-ID: <355566.c2484579394@nixpkgs.nixlore.dev>
In-Reply-To: <355566@nixpkgs.nixlore.dev>
References: <355566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355566#issuecomment-2484579394
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-355566-to-release-24.11 origin/release-24.11
cd .worktree/backport-355566-to-release-24.11
git switch --create backport-355566-to-release-24.11
git cherry-pick -x ac5655b48f73b014f7185a5e0c0cf7ddfcf7fa2e 55d3371c22f33b5062494c7a9dc97fbcaa3b1b18
```
