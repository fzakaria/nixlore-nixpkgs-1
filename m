From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ferretdb: fix broken link to documentation
Date: Mon, 23 Oct 2023 20:53:57 +0000
Message-ID: <262978.c1776003865@nixpkgs.nixlore.dev>
In-Reply-To: <262978@nixpkgs.nixlore.dev>
References: <262978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262978#issuecomment-1776003865
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-262978-to-release-23.05 origin/release-23.05
cd .worktree/backport-262978-to-release-23.05
git checkout -b backport-262978-to-release-23.05
ancref=$(git merge-base a2f9450f851c5aa49db37c275e04a2a1696dfbdb 5237796f2bd081eb4fd44687ecb49e720308d8ae)
git cherry-pick -x $ancref..5237796f2bd081eb4fd44687ecb49e720308d8ae
```
