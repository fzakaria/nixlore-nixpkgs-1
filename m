From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39: 3.9.18 -> 3.9.19; python310: 3.10.13 -> 3.10.14
Date: Tue, 26 Mar 2024 00:49:07 +0000
Message-ID: <298085.c2019191896@nixpkgs.nixlore.dev>
In-Reply-To: <298085@nixpkgs.nixlore.dev>
References: <298085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298085#issuecomment-2019191896
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-23.11
git worktree add -d .worktree/backport-298085-to-staging-23.11 origin/staging-23.11
cd .worktree/backport-298085-to-staging-23.11
git switch --create backport-298085-to-staging-23.11
git cherry-pick -x f99f5b440950bd80567602f3adf68a4323b698ae ffdc76613b4771c294097b4e78df626684ba875a
```
