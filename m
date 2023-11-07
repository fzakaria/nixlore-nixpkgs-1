From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: 6.0.27 -> 6.0.30
Date: Tue, 07 Nov 2023 12:30:14 +0000
Message-ID: <265541.c1798408645@nixpkgs.nixlore.dev>
In-Reply-To: <265541@nixpkgs.nixlore.dev>
References: <265541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265541#issuecomment-1798408645
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-265541-to-release-23.05 origin/release-23.05
cd .worktree/backport-265541-to-release-23.05
git checkout -b backport-265541-to-release-23.05
ancref=$(git merge-base 231e60ee5c1b1f1fcbec7f867e3f57731ccc661e 1817b5bdb0f429ee8353217f257456059490dac7)
git cherry-pick -x $ancref..1817b5bdb0f429ee8353217f257456059490dac7
```
