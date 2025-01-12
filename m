From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: fix GO_NO_VENDOR_CHECKS for v1.23+
Date: Sun, 12 Jan 2025 13:59:00 +0000
Message-ID: <372367.c2585745810@nixpkgs.nixlore.dev>
In-Reply-To: <372367@nixpkgs.nixlore.dev>
References: <372367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372367#issuecomment-2585745810
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-372367-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-372367-to-staging-24.11
git switch --create backport-372367-to-staging-24.11
git cherry-pick -x 75dfe81caf85265943e23070f98c1ddc8c69aa18
```
