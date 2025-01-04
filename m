From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloudXXPackages.apps.recognize: use lib.{getExe,getDev}, fix typo
Date: Sat, 04 Jan 2025 00:52:56 +0000
Message-ID: <366247.c2569972307@nixpkgs.nixlore.dev>
In-Reply-To: <366247@nixpkgs.nixlore.dev>
References: <366247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366247#issuecomment-2569972307
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-366247-to-release-24.11 origin/release-24.11
cd .worktree/backport-366247-to-release-24.11
git switch --create backport-366247-to-release-24.11
git cherry-pick -x 28765958d2d4aeb14a6687b60d2ffa735b816e6f 4bdb74811ea2b24688e5995e004c47444a905d0b
```
