From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: update municorn
Date: Sat, 26 Apr 2025 03:25:47 +0000
Message-ID: <401935.c2831796923@nixpkgs.nixlore.dev>
In-Reply-To: <401935@nixpkgs.nixlore.dev>
References: <401935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401935#issuecomment-2831796923
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-401935-to-release-24.11 origin/release-24.11
cd .worktree/backport-401935-to-release-24.11
git switch --create backport-401935-to-release-24.11
git cherry-pick -x 040b39c5b5ec3feff1a89d2e390c7b4f477cb1da
```
