From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {ungoogled-,}chromium: 118.0.5993.70 -> 118.0.5993.88, fix update.py
Date: Fri, 20 Oct 2023 14:58:15 +0000
Message-ID: <262147.c1772902612@nixpkgs.nixlore.dev>
In-Reply-To: <262147@nixpkgs.nixlore.dev>
References: <262147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262147#issuecomment-1772902612
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-262147-to-release-23.05 origin/release-23.05
cd .worktree/backport-262147-to-release-23.05
git checkout -b backport-262147-to-release-23.05
ancref=$(git merge-base d042a296139c6a111be3e3d5dc9ef6783b5e7c16 658e9ad1ae0034c1ddf3fa74db18ebddabe82370)
git cherry-pick -x $ancref..658e9ad1ae0034c1ddf3fa74db18ebddabe82370
```
