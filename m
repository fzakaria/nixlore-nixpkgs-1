From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib-ng: 2.1.3 -> 2.1.4
Date: Fri, 20 Oct 2023 21:32:38 +0000
Message-ID: <262267.c1773420690@nixpkgs.nixlore.dev>
In-Reply-To: <262267@nixpkgs.nixlore.dev>
References: <262267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262267#issuecomment-1773420690
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-262267-to-release-23.05 origin/release-23.05
cd .worktree/backport-262267-to-release-23.05
git checkout -b backport-262267-to-release-23.05
ancref=$(git merge-base 85e9ce0b58b2f311af667e366ceac934c6ff7f8e c386145eb65a6ed266d8d149cbcfcef49a4282b6)
git cherry-pick -x $ancref..c386145eb65a6ed266d8d149cbcfcef49a4282b6
```
