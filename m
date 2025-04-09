From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-beta-unwrapped: 137.0b6 -> 138.0b4
Date: Wed, 09 Apr 2025 15:41:58 +0000
Message-ID: <397186.c2790157435@nixpkgs.nixlore.dev>
In-Reply-To: <397186@nixpkgs.nixlore.dev>
References: <397186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397186#issuecomment-2790157435
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-397186-to-release-24.11 origin/release-24.11
cd .worktree/backport-397186-to-release-24.11
git switch --create backport-397186-to-release-24.11
git cherry-pick -x 57ffc96875f6ec4fd6b3a4cf212b87ae9ece1800
```
