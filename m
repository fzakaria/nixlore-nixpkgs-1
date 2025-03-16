From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma6: add qtimageformats to the requiredPackages
Date: Sun, 16 Mar 2025 05:52:50 +0000
Message-ID: <306227.c2727211640@nixpkgs.nixlore.dev>
In-Reply-To: <306227@nixpkgs.nixlore.dev>
References: <306227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306227#issuecomment-2727211640
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-306227-to-release-24.11 origin/release-24.11
cd .worktree/backport-306227-to-release-24.11
git switch --create backport-306227-to-release-24.11
git cherry-pick -x 8abd7b32202df6c492446edb05ef925af1515e18
```
