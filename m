From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rectangle-pro: refactor, 3.0.19 -> 3.0.37
Date: Thu, 12 Dec 2024 09:16:28 +0000
Message-ID: <357245.c2538306359@nixpkgs.nixlore.dev>
In-Reply-To: <357245@nixpkgs.nixlore.dev>
References: <357245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357245#issuecomment-2538306359
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-357245-to-release-24.05 origin/release-24.05
cd .worktree/backport-357245-to-release-24.05
git switch --create backport-357245-to-release-24.05
git cherry-pick -x df6a05187001a25b0bbebd16bf19d842969a4a27
```
