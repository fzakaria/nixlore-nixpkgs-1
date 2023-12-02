From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [23.05] python3Packages.gevent: add patch for CVE-2023-41419
Date: Sat, 02 Dec 2023 11:56:27 +0000
Message-ID: <270159.c1837130708@nixpkgs.nixlore.dev>
In-Reply-To: <270159@nixpkgs.nixlore.dev>
References: <270159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270159#issuecomment-1837130708
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-23.11
git worktree add -d .worktree/backport-270159-to-staging-23.11 origin/staging-23.11
cd .worktree/backport-270159-to-staging-23.11
git checkout -b backport-270159-to-staging-23.11
ancref=$(git merge-base 0e4df6419ae85cbbaa0b1be34140dc9a2f1e845b 96cb82f81bdfa757a062729f026ef5401f9529a9)
git cherry-pick -x $ancref..96cb82f81bdfa757a062729f026ef5401f9529a9
```
