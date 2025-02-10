From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-ge-bin: GE-Proton9-24 -> GE-Proton9-25
Date: Mon, 10 Feb 2025 10:25:18 +0000
Message-ID: <380801.c2647559247@nixpkgs.nixlore.dev>
In-Reply-To: <380801@nixpkgs.nixlore.dev>
References: <380801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380801#issuecomment-2647559247
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-380801-to-release-24.11 origin/release-24.11
cd .worktree/backport-380801-to-release-24.11
git switch --create backport-380801-to-release-24.11
git cherry-pick -x c62d1dce962ec2d9adbf557f64e6ee453bca40c6
```
