From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages_ham: fold into standard kernels
Date: Thu, 26 Jun 2025 15:35:21 +0000
Message-ID: <419546.c3008914507@nixpkgs.nixlore.dev>
In-Reply-To: <419546@nixpkgs.nixlore.dev>
References: <419546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419546#issuecomment-3008914507
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-419546-to-release-25.05 origin/release-25.05
cd .worktree/backport-419546-to-release-25.05
git switch --create backport-419546-to-release-25.05
git cherry-pick -x d735743b3984a9b0a0808adab35ccc8c174bdd95 56cbb4e5d8c3b45d577964ea9e11a5a1da9ee2aa
```
