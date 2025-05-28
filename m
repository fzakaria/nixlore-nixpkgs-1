From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_29: fix loongarch64-linux build
Date: Wed, 28 May 2025 16:09:55 +0000
Message-ID: <411717.c2916888889@nixpkgs.nixlore.dev>
In-Reply-To: <411717@nixpkgs.nixlore.dev>
References: <411717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411717#issuecomment-2916888889
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-411717-to-release-24.11 origin/release-24.11
cd .worktree/backport-411717-to-release-24.11
git switch --create backport-411717-to-release-24.11
git cherry-pick -x 0269995815f734088a9d547701fa1e3aafd1d256
```
