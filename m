From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls_2: 2.28.9 -> 2.28.10
Date: Sun, 08 Jun 2025 07:41:02 +0000
Message-ID: <414320.c2953680190@nixpkgs.nixlore.dev>
In-Reply-To: <414320@nixpkgs.nixlore.dev>
References: <414320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414320#issuecomment-2953680190
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-414320-to-release-25.05 origin/release-25.05
cd .worktree/backport-414320-to-release-25.05
git switch --create backport-414320-to-release-25.05
git cherry-pick -x ec2b95cf8654a8c1f531f22626a7ffd7a59555e1
```
