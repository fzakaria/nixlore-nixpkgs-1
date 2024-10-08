From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2024-10-04
Date: Tue, 08 Oct 2024 06:11:08 +0000
Message-ID: <346523.c2398935730@nixpkgs.nixlore.dev>
In-Reply-To: <346523@nixpkgs.nixlore.dev>
References: <346523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346523#issuecomment-2398935730
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-346523-to-release-24.05 origin/release-24.05
cd .worktree/backport-346523-to-release-24.05
git switch --create backport-346523-to-release-24.05
git cherry-pick -x 76bd7b41c80200f6bb2ed735dbd869cf907c3d44 154b16f3929a2601dfd632e0e30cf97f77084713
```
