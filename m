From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deltachat-desktop: 1.40.4 -> unstable-2023-11-02 (security)
Date: Fri, 03 Nov 2023 14:54:55 +0000
Message-ID: <265024.c1792590909@nixpkgs.nixlore.dev>
In-Reply-To: <265024@nixpkgs.nixlore.dev>
References: <265024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265024#issuecomment-1792590909
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-265024-to-release-23.05 origin/release-23.05
cd .worktree/backport-265024-to-release-23.05
git checkout -b backport-265024-to-release-23.05
ancref=$(git merge-base 225d785e7de16e618116d6eaa9df89805d5d35f3 fcb19bae00e9d3fd5ecf4a1f80cf33248bf7f714)
git cherry-pick -x $ancref..fcb19bae00e9d3fd5ecf4a1f80cf33248bf7f714
```
