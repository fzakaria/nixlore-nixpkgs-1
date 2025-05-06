From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-beta-bin-unwrapped: 138.0b9 -> 139.0b4
Date: Tue, 06 May 2025 20:47:38 +0000
Message-ID: <404691.c2855936560@nixpkgs.nixlore.dev>
In-Reply-To: <404691@nixpkgs.nixlore.dev>
References: <404691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404691#issuecomment-2855936560
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-404691-to-release-24.11 origin/release-24.11
cd .worktree/backport-404691-to-release-24.11
git switch --create backport-404691-to-release-24.11
git cherry-pick -x 7b4bc6b6a4547e7679a7d273091730cacf772f2c
```
