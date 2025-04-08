From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_28: init at 2.28.1pre
Date: Tue, 08 Apr 2025 17:35:16 +0000
Message-ID: <396710.c2787193568@nixpkgs.nixlore.dev>
In-Reply-To: <396710@nixpkgs.nixlore.dev>
References: <396710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396710#issuecomment-2787193568
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-396710-to-release-24.11 origin/release-24.11
cd .worktree/backport-396710-to-release-24.11
git switch --create backport-396710-to-release-24.11
git cherry-pick -x e6b6920aa1635b7429948f9a2c1d58ab4ea4f09e
```
