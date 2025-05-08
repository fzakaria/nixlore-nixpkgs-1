From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app-unwrapped: 0.9.3 -> 0.9.5
Date: Thu, 08 May 2025 19:37:01 +0000
Message-ID: <404709.c2864087397@nixpkgs.nixlore.dev>
In-Reply-To: <404709@nixpkgs.nixlore.dev>
References: <404709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404709#issuecomment-2864087397
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-404709-to-release-24.11 origin/release-24.11
cd .worktree/backport-404709-to-release-24.11
git switch --create backport-404709-to-release-24.11
git cherry-pick -x c02bcbc2206ccce5ec027da7f6e24762a0ebb8ac
```
