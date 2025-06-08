From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-beta-bin-unwrapped: 140.0b4 -> 140.0b6
Date: Sun, 08 Jun 2025 11:06:04 +0000
Message-ID: <414855.c2953943997@nixpkgs.nixlore.dev>
In-Reply-To: <414855@nixpkgs.nixlore.dev>
References: <414855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414855#issuecomment-2953943997
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-414855-to-release-24.11 origin/release-24.11
cd .worktree/backport-414855-to-release-24.11
git switch --create backport-414855-to-release-24.11
git cherry-pick -x b288556394311e7723ec49eff067a288baa7a8b6
```
