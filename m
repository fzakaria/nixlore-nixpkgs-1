From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uamqp: drop
Date: Thu, 12 Jun 2025 02:56:28 +0000
Message-ID: <415985.c2964869313@nixpkgs.nixlore.dev>
In-Reply-To: <415985@nixpkgs.nixlore.dev>
References: <415985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415985#issuecomment-2964869313
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-415985-to-release-25.05 origin/release-25.05
cd .worktree/backport-415985-to-release-25.05
git switch --create backport-415985-to-release-25.05
git cherry-pick -x 428b63d4ace52e07d0dee3747a1d9dfa759bc064
```
