From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxidized: fix ssh support
Date: Sun, 07 Sep 2025 12:03:04 +0000
Message-ID: <425381.c3263725832@nixpkgs.nixlore.dev>
In-Reply-To: <425381@nixpkgs.nixlore.dev>
References: <425381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425381#issuecomment-3263725832
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-425381-to-release-25.05 origin/release-25.05
cd .worktree/backport-425381-to-release-25.05
git switch --create backport-425381-to-release-25.05
git cherry-pick -x 6f861517a99ef18c3367104919061f6c69abc278 5e6b052fc149d3c0e99aa68adf82a50b43eb6229
```
