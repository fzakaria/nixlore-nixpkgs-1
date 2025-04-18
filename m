From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: 3.10.2 -> 3.10.3
Date: Fri, 18 Apr 2025 19:29:01 +0000
Message-ID: <398947.c2816070995@nixpkgs.nixlore.dev>
In-Reply-To: <398947@nixpkgs.nixlore.dev>
References: <398947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398947#issuecomment-2816070995
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-398947-to-release-24.11 origin/release-24.11
cd .worktree/backport-398947-to-release-24.11
git switch --create backport-398947-to-release-24.11
git cherry-pick -x dafbe823bebc01f28e058c532b2d17c62e418fc7 24086345fe1c535b44a8471143049141b48e3bc7
```
