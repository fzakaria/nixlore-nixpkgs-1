From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: fix com.google.Chrome.desktop
Date: Sun, 18 May 2025 16:36:33 +0000
Message-ID: <407964.c2889088676@nixpkgs.nixlore.dev>
In-Reply-To: <407964@nixpkgs.nixlore.dev>
References: <407964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407964#issuecomment-2889088676
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-407964-to-release-25.05 origin/release-25.05
cd .worktree/backport-407964-to-release-25.05
git switch --create backport-407964-to-release-25.05
git cherry-pick -x 6759d61d8d692082a2175cec397f2a7c511d4058
```
