From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart-mail: 0.11.8 -> 0.12.2
Date: Sun, 01 Jun 2025 20:59:13 +0000
Message-ID: <409178.c2927892642@nixpkgs.nixlore.dev>
In-Reply-To: <409178@nixpkgs.nixlore.dev>
References: <409178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409178#issuecomment-2927892642
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-409178-to-release-25.05 origin/release-25.05
cd .worktree/backport-409178-to-release-25.05
git switch --create backport-409178-to-release-25.05
git cherry-pick -x 69ae3ba1f6efc74f668a66fcc43710ab9eefbb12 1069853a494592d2314bbda61fe68a930b3ca780 c901728be9b6f6ac34fddc1fb3703b2f4f8ab8be
```
