From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wavebox: 10.136.15-2 -> 10.137.9-2
Date: Sun, 15 Jun 2025 21:47:33 +0000
Message-ID: <414750.c2974708184@nixpkgs.nixlore.dev>
In-Reply-To: <414750@nixpkgs.nixlore.dev>
References: <414750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414750#issuecomment-2974708184
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-414750-to-release-25.05 origin/release-25.05
cd .worktree/backport-414750-to-release-25.05
git switch --create backport-414750-to-release-25.05
git cherry-pick -x ae3ac94bf45676f46d4532904c252486b440b932
```
