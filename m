From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_{13,14,15,16,17,18,git}: commonify the default.nix
Date: Wed, 24 Jul 2024 17:25:19 +0000
Message-ID: <325175.c2248541943@nixpkgs.nixlore.dev>
In-Reply-To: <325175@nixpkgs.nixlore.dev>
References: <325175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325175#issuecomment-2248541943
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-325175-to-release-24.05 origin/release-24.05
cd .worktree/backport-325175-to-release-24.05
git switch --create backport-325175-to-release-24.05
git cherry-pick -x 80e3c2c5d0d2138fad54896a19dc64260a066304 cfe063d174d955f88ce73e39a6de2bced18de065
```
