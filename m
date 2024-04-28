From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: 124.0.2478.51 -> 124.0.2478.67
Date: Sun, 28 Apr 2024 15:05:23 +0000
Message-ID: <307436.c2081514690@nixpkgs.nixlore.dev>
In-Reply-To: <307436@nixpkgs.nixlore.dev>
References: <307436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307436#issuecomment-2081514690
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-307436-to-release-23.11 origin/release-23.11
cd .worktree/backport-307436-to-release-23.11
git switch --create backport-307436-to-release-23.11
git cherry-pick -x 09f34aa2dd42c26311352797563f1c5da33ac339
```
