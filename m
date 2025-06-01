From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ncdu: move to by-name, add updateScript, adopt
Date: Sun, 01 Jun 2025 00:55:34 +0000
Message-ID: <411372.c2926182469@nixpkgs.nixlore.dev>
In-Reply-To: <411372@nixpkgs.nixlore.dev>
References: <411372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411372#issuecomment-2926182469
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-411372-to-release-25.05 origin/release-25.05
cd .worktree/backport-411372-to-release-25.05
git switch --create backport-411372-to-release-25.05
git cherry-pick -x 0055175761885d116b7805c3e4845ab52038484b ab6e46604d6627c3f54791ce32a136c792719390 eb6138d3584a1b75671f6a8c65306298f331733f e9350edebf89cea7145a67cbed3b25faf8c49b59 5436ceef5397d9c7600953c442a84bf0db57bce0
```
