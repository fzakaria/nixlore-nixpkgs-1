From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screen: 5.0.0 -> 5.0.1
Date: Fri, 16 May 2025 13:57:08 +0000
Message-ID: <407576.c2886802858@nixpkgs.nixlore.dev>
In-Reply-To: <407576@nixpkgs.nixlore.dev>
References: <407576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407576#issuecomment-2886802858
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-407576-to-release-24.11 origin/release-24.11
cd .worktree/backport-407576-to-release-24.11
git switch --create backport-407576-to-release-24.11
git cherry-pick -x 093210240256a91f1aa232b24a275fa614289e0f
```
