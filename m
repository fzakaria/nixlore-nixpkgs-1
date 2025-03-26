From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `pkgs/tools/package-management/nix/default.nix`: Format
Date: Wed, 26 Mar 2025 20:58:27 +0000
Message-ID: <393498.c2755732955@nixpkgs.nixlore.dev>
In-Reply-To: <393498@nixpkgs.nixlore.dev>
References: <393498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393498#issuecomment-2755732955
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-393498-to-release-24.11 origin/release-24.11
cd .worktree/backport-393498-to-release-24.11
git switch --create backport-393498-to-release-24.11
git cherry-pick -x ab043a85689a8f38be8a5723a9dac28c0f730214
```
