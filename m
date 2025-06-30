From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signalbackup-tools: 20250626 -> 20250630-2
Date: Mon, 30 Jun 2025 20:11:36 +0000
Message-ID: <421311.c3020550645@nixpkgs.nixlore.dev>
In-Reply-To: <421311@nixpkgs.nixlore.dev>
References: <421311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421311#issuecomment-3020550645
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-421311-to-release-25.05 origin/release-25.05
cd .worktree/backport-421311-to-release-25.05
git switch --create backport-421311-to-release-25.05
git cherry-pick -x 7db138cd3f949a141b94a081066e1f4d6860d552
```
