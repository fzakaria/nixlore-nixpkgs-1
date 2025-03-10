From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papermc: 1.21.4-175 -> 1.21.4-207
Date: Mon, 10 Mar 2025 08:04:13 +0000
Message-ID: <380104.c2709727766@nixpkgs.nixlore.dev>
In-Reply-To: <380104@nixpkgs.nixlore.dev>
References: <380104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380104#issuecomment-2709727766
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-380104-to-release-24.11 origin/release-24.11
cd .worktree/backport-380104-to-release-24.11
git switch --create backport-380104-to-release-24.11
git cherry-pick -x 74dfb0428ac428d39a44e559eef183f09ad683e1
```
