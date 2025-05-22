From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add test for specialisations
Date: Thu, 22 May 2025 17:41:45 +0000
Message-ID: <409535.c2902060192@nixpkgs.nixlore.dev>
In-Reply-To: <409535@nixpkgs.nixlore.dev>
References: <409535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409535#issuecomment-2902060192
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-409535-to-release-25.05 origin/release-25.05
cd .worktree/backport-409535-to-release-25.05
git switch --create backport-409535-to-release-25.05
git cherry-pick -x 771d70fb47e41f70704fde7bb0c7dde063bbbab6
```
