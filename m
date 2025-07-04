From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmbootstrap: 3.5.0 -> 3.5.2
Date: Fri, 04 Jul 2025 12:24:41 +0000
Message-ID: <421856.c3036023704@nixpkgs.nixlore.dev>
In-Reply-To: <421856@nixpkgs.nixlore.dev>
References: <421856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421856#issuecomment-3036023704
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-421856-to-release-25.05 origin/release-25.05
cd .worktree/backport-421856-to-release-25.05
git switch --create backport-421856-to-release-25.05
git cherry-pick -x 9eeac4744d401c45f12f36a6e5a8ba4f43dc92cc
```
