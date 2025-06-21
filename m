From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] presenterm: fix linking to libsixel on darwin & refactor
Date: Sat, 21 Jun 2025 10:08:41 +0000
Message-ID: <418671.c2993500817@nixpkgs.nixlore.dev>
In-Reply-To: <418671@nixpkgs.nixlore.dev>
References: <418671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418671#issuecomment-2993500817
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-418671-to-release-25.05 origin/release-25.05
cd .worktree/backport-418671-to-release-25.05
git switch --create backport-418671-to-release-25.05
git cherry-pick -x 481fe0b915f5bf922eeda4613e1711c578bb86c9 ee9ecc47d8240bd88dd4cd15de36266460e71ce5
```
